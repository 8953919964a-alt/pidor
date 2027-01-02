package eiv2.spawn;

import net.fabricmc.api.ClientModInitializer;
import net.fabricmc.fabric.api.client.event.lifecycle.v1.ClientTickEvents;
import net.fabricmc.fabric.api.client.keybinding.v1.KeyBindingHelper;
import net.fabricmc.fabric.api.client.rendering.v1.EntityRendererRegistry;
import net.fabricmc.fabric.api.client.item.v1.ItemTooltipCallback;
import net.fabricmc.fabric.api.client.rendering.v1.HudRenderCallback;
import net.minecraft.client.MinecraftClient;
import net.fabricmc.fabric.api.client.screen.v1.ScreenEvents;
import net.fabricmc.fabric.api.client.screen.v1.ScreenMouseEvents;
import net.minecraft.client.gui.screen.Screen;
import net.minecraft.client.gui.screen.ingame.HandledScreen;
import net.minecraft.client.gui.screen.ingame.InventoryScreen;
import net.minecraft.screen.slot.Slot;
import eiv2.spawn.mixin.HandledScreenAccessor;
import net.minecraft.client.option.KeyBinding;
import net.minecraft.item.ItemStack;
import net.minecraft.text.Text;
import net.minecraft.util.Formatting;
import net.minecraft.util.hit.HitResult;

import java.util.List;
import net.minecraft.client.render.entity.VillagerEntityRenderer;
import net.minecraft.client.util.InputUtil;
import net.minecraft.util.math.Vec3d;
import org.lwjgl.glfw.GLFW;

/** Клиент: рендер жителей, дэш на F (ванилла-свап рук на F убран), кастомный HUD. */
public class Eiv2SpawnClient implements ClientModInitializer {
    public static KeyBinding dashKey;
    public static KeyBinding bestiaryKey;
    public static KeyBinding questsKey; // v73: журнал квестов на J
    private static boolean swapUnbound = false;
    /** Тик клиента (player.age) последнего дэша — для индикатора кулдауна в HUD. */
    public static volatile long lastDashClientTick = -10000;
    private static boolean prevAttackPressed = false;
    private static volatile String pendingNpcRole = null; // v87: экран NPC — следующим тиком после ПКМ
    private static boolean prevKeyX = false; // v78: фронт клавиши X для бестиария
    private static boolean deathScreenActive = false; // v98: диагностика один раз на смерть
    private static int deadTicks = 0; // v101: сколько тиков подряд клиент видит hp<=0

    @Override
    public void onInitializeClient() {
        EntityRendererRegistry.register(ModEntities.NPC, VillagerEntityRenderer::new);
        dashKey = KeyBindingHelper.registerKeyBinding(
                new KeyBinding("key.eiv2spawn.dash", InputUtil.Type.KEYSYM, GLFW.GLFW_KEY_F, "category.eiv2spawn"));
        bestiaryKey = KeyBindingHelper.registerKeyBinding(
                new KeyBinding("key.eiv2spawn.bestiary", InputUtil.Type.KEYSYM, GLFW.GLFW_KEY_X, "category.eiv2spawn"));
        questsKey = KeyBindingHelper.registerKeyBinding(
                new KeyBinding("key.eiv2spawn.quests", InputUtil.Type.KEYSYM, GLFW.GLFW_KEY_J, "category.eiv2spawn"));
        HudRenderCallback.EVENT.register(AzerusHud::render);
        // v86: ПКМ по NPC открывает кастомный экран на клиенте (серверная сессия — обычный UseEntityCallback)
        net.fabricmc.fabric.api.event.player.UseEntityCallback.EVENT.register((player, world, hand, entity, hitResult) -> {
            if (hand != net.minecraft.util.Hand.MAIN_HAND) return net.minecraft.util.ActionResult.PASS;
            if (!(entity instanceof net.minecraft.entity.passive.VillagerEntity) || entity instanceof Eiv2NpcEntity) return net.minecraft.util.ActionResult.PASS;
            // v87: роль — по тегам ИЛИ по имени NPC (командные теги до клиента могут не доходить)
            String found = null;
            try {
                for (String k : new String[]{"elder", "merchant", "trainer", "smith", "crafter", "archivist", "lorekeeper"}) {
                    if (entity.getCommandTags().contains("e2_" + k)) { found = k; break; }
                }
            } catch (Throwable ignored) { }
            if (found == null) {
                try {
                    var cn = entity.getCustomName();
                    if (cn != null) {
                        String n = cn.getString();
                        if (n.contains("Ульрик")) found = "elder";
                        else if (n.contains("Ярина")) found = "merchant";
                        else if (n.contains("Олаф")) found = "trainer";
                        else if (n.contains("Дурин")) found = "smith";
                        else if (n.contains("Ремиус")) found = "crafter";
                        else if (n.contains("Таль")) found = "archivist";
                        else if (n.contains("Млада")) found = "lorekeeper";
                    }
                } catch (Throwable ignored) { }
            }
            if (found == null) return net.minecraft.util.ActionResult.PASS;
            Eiv2Spawn.LOGGER.info("EIV2Spawn client: RMB NPC -> screen pending role={}", found);
            pendingNpcRole = found; // экран откроет END_CLIENT_TICK следующим тиком
            return net.minecraft.util.ActionResult.SUCCESS;
        });
        // v84: ScreenEvents-дубль заточки УБРАН — allowMouseClick у Fabric: false = ОТМЕНА клика,
        // поэтому дубль отменял вообще все клики в инвентаре. Работает только InventorySharpenMixin.
        // шанс заточки прямо в подсказке при наведении (не в чат)
        ItemTooltipCallback.EVENT.register((stack, context, type, lines) -> {
            try {
                addSharpenTooltip(stack, lines);
            } catch (Throwable ignored) {
            }
        });
        ClientTickEvents.END_CLIENT_TICK.register(client -> {
            if (!swapUnbound && client.options != null) {
                // F больше не меняет руки: эту клавишу занимает дэш
                client.options.swapHandsKey.setBoundKey(InputUtil.UNKNOWN_KEY);
                KeyBinding.updateKeysByCode();
                swapUnbound = true;
            }
            if (client.player == null || client.world == null) return;
            // v87: открытие экрана NPC отложено на тик после ПКМ (не внутри interact-цепочки)
            if (pendingNpcRole != null) {
                String pendingRole = pendingNpcRole;
                pendingNpcRole = null;
                if (client.currentScreen == null) client.setScreen(new NpcScreen(pendingRole));
            }
            // v101: клиентский watchdog смерти. Серверный респавн мог потеряться за паузой/фокусом окна
            // (latest-10: пауза ровно в секунду респавна, клиентское закрытие экрана не залогировано) —
            // тогда клиент остаётся «мёртвым» при живом серверном игроке. Каждые 10 c шлём PERFORM_RESPAWN.
            if (client.player.getHealth() <= 0.0F) {
                deadTicks++;
                if (deadTicks % 200 == 0) {
                    Eiv2Spawn.LOGGER.warn("EIV2Spawn client: player dead {} ticks (hp={} screen={}), requesting perform-respawn",
                            deadTicks, client.player.getHealth(), client.currentScreen == null ? "none" : client.currentScreen.getClass().getSimpleName());
                    try {
                        client.player.networkHandler.sendPacket(new net.minecraft.network.packet.c2s.play.ClientStatusC2SPacket(
                                net.minecraft.network.packet.c2s.play.ClientStatusC2SPacket.Mode.PERFORM_RESPAWN));
                    } catch (Throwable ignored) { }
                }
            } else {
                if (deadTicks > 0) {
                    Eiv2Spawn.LOGGER.info("EIV2Spawn client: alive again after {} dead ticks hp={} creative={} spectator={}",
                            deadTicks, client.player.getHealth(), client.player.isCreative(), client.player.isSpectator());
                }
                deadTicks = 0;
            }
            // v77: смерть a la Elden Ring — ванильный экран смерти подменяем своим чёрным (авто-возрождение сервером)
            if (client.player.getHealth() <= 0.0F
                    && client.currentScreen instanceof net.minecraft.client.gui.screen.DeathScreen) {
                client.setScreen(new DeathScreen());
                if (!deathScreenActive) { // v98: видно в latest.log, дошёл ли респавн до клиента
                    deathScreenActive = true;
                    Eiv2Spawn.LOGGER.info("EIV2Spawn client: death screen shown hp={}", client.player.getHealth());
                }
                return;
            }
            // v89: сервер оживил игрока (авто-респавн) — пакет респавна наш кастомный экран не закрывает,
            // закрываем сами, когда здоровье снова > 0 (иначе чёрный экран остаётся после входа/оживления)
            if (client.player.getHealth() > 0.0F && client.currentScreen instanceof DeathScreen) {
                client.setScreen(null);
                if (deathScreenActive) { // v98: клиент увидел живое здоровье после респавна
                    deathScreenActive = false;
                    Eiv2Spawn.LOGGER.info("EIV2Spawn client: death screen closed, hp={} creative={} spectator={}",
                            client.player.getHealth(), client.player.isCreative(), client.player.isSpectator());
                }
            }
            // v73: экраны по клавишам (X — бестиарий, J — журнал квестов); раньше открытие бестиария
            // вообще отсутствовало в коде (только регистрация клавиши) — экран было не открыть.
            // v78: сырой опрос X (обход конфликтов биндов у других модов) + обычный бинд ниже
            boolean xNow = false;
            try { xNow = InputUtil.isKeyPressed(client.getWindow().getHandle(), GLFW.GLFW_KEY_X); } catch (Throwable ignored) { }
            if (xNow && !prevKeyX && client.currentScreen == null) client.setScreen(new BestiaryScreen());
            prevKeyX = xNow;
            while (bestiaryKey.wasPressed()) {
                if (client.currentScreen == null) client.setScreen(new BestiaryScreen());
            }
            while (questsKey.wasPressed()) {
                if (client.currentScreen == null) client.setScreen(new QuestJournalScreen());
            }
            // заточка в мире: звезда в главной руке, вещь в левой, клик ЛКМ в воздух
            boolean attackNow = client.options.attackKey.isPressed();
            if (attackNow && !prevAttackPressed && client.currentScreen == null
                    && client.player.networkHandler != null
                    && client.crosshairTarget != null && client.crosshairTarget.getType() == HitResult.Type.MISS) {
                int kind = Sharpen.starKind(client.player.getMainHandStack());
                if (kind >= 0 && Sharpen.isEnhanceable(client.player.getOffHandStack())) {
                    client.player.networkHandler.sendChatCommand("eiv2sharpen hand " + kind);
                }
            }
            prevAttackPressed = attackNow;
            while (dashKey.wasPressed()) {
                if (client.currentScreen == null && (client.player.age - lastDashClientTick >= 40 || client.player.age < lastDashClientTick)) { // v93: age сбрасывается при респавне — иначе дэш мёртв до её догоняния
                    lastDashClientTick = client.player.age;
                    // мгновенный рывок на клиенте; сервер подтверждает той же командой /eiv2dash
                    var p = client.player;
                    Vec3d look = p.getRotationVec(1.0f);
                    Vec3d horiz = new Vec3d(look.x, 0, look.z);
                    if (horiz.lengthSquared() < 1e-6) horiz = Vec3d.fromPolar(0, p.getYaw());
                    horiz = horiz.normalize();
                    double newY = p.isOnGround() ? 0.42 : Math.max(p.getVelocity().y, 0.22);
                    p.setVelocity(horiz.x * 1.9, newY, horiz.z * 1.9);
                    p.velocityModified = true;
                    p.fallDistance = 0F;
                    if (p.networkHandler != null) {
                        p.networkHandler.sendChatCommand("eiv2dash");
                    }
                }
            }
        });
    }

    /** При наведении на вещь Эйвары с звездой (на курсоре или в руке) — шанс прямо в тултипе. */
    private static void addSharpenTooltip(ItemStack stack, List<Text> lines) {
        if (stack == null || stack.isEmpty()) return;
        MinecraftClient client = MinecraftClient.getInstance();
        if (client.player == null) return;
        if (Sharpen.starKind(stack) >= 0) {
            lines.add(Text.literal("ЛКМ по предмету в инвентаре — заточка").formatted(Formatting.GRAY));
            return;
        }
        if (!Sharpen.isEnhanceable(stack)) return;
        int kind = -1;
        if (client.currentScreen instanceof HandledScreen) {
            kind = Sharpen.starKind(((eiv2.spawn.mixin.HandledScreenAccessor) client.currentScreen).getHandler().getCursorStack());
        }
        if (kind < 0) kind = Sharpen.starKind(client.player.getMainHandStack());
        if (kind < 0) kind = Sharpen.starKind(client.player.getOffHandStack());
        if (kind < 0) return;
        int lvl = Sharpen.customData(stack).getInt("e2_enh");
        if (lvl >= 10) {
            lines.add(Text.literal("Заточка максимальная: +10").formatted(Formatting.GOLD));
            return;
        }
        lines.add(Text.literal("Шанс заточки: " + Sharpen.CHANCE[Math.max(0, lvl)] + "%").formatted(Formatting.GOLD));
        if (kind == 0) {
            lines.add(Text.literal("При провале предмет сломается").formatted(Formatting.RED));
        } else {
            lines.add(Text.literal("При провале: предмет цел, −1 уровень").formatted(Formatting.AQUA));
        }
    }
}
