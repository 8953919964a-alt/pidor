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
    private static boolean prevKeyX = false; // v78: фронт клавиши X для бестиария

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
        // v79: дубль заточки через Fabric ScreenEvents (страховка, если миксин не применится)
        ScreenEvents.AFTER_INIT.register((client, screen, scaledWidth, scaledHeight) -> {
            if (screen instanceof InventoryScreen && client.player != null) {
                ScreenMouseEvents.allowMouseClick((Screen) screen).register((scr, mouseX, mouseY, button) -> {
                    try {
                        if (button != 0 || client.player == null || client.player.networkHandler == null) return false;
                        HandledScreenAccessor acc = (HandledScreenAccessor) scr;
                        Slot slot = acc.getFocusedSlot();
                        if (slot == null) return false;
                        int kind = Sharpen.starKind(acc.getHandler().getCursorStack());
                        if (kind < 0) return false;
                        ItemStack target = slot.getStack();
                        if (target == null || target.isEmpty() || !Sharpen.isEnhanceable(target)) return false;
                        client.player.networkHandler.sendChatCommand("eiv2sharpen gui " + slot.id + " " + kind);
                        return true;
                    } catch (Throwable ignored) {
                        return false;
                    }
                });
            }
        });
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
            // v77: смерть a la Elden Ring — ванильный экран смерти подменяем своим чёрным (авто-возрождение сервером)
            if (client.player.getHealth() <= 0.0F
                    && client.currentScreen instanceof net.minecraft.client.gui.screen.DeathScreen) {
                client.setScreen(new DeathScreen());
                return;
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
                if (client.currentScreen == null && client.player.age - lastDashClientTick >= 40) {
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
