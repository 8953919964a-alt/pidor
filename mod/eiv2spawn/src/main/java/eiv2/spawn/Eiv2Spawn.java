package eiv2.spawn;

import net.fabricmc.api.ModInitializer;
import net.fabricmc.fabric.api.command.v2.CommandRegistrationCallback;
import net.fabricmc.fabric.api.event.lifecycle.v1.ServerLifecycleEvents;
import net.fabricmc.fabric.api.event.lifecycle.v1.ServerTickEvents;
import net.fabricmc.fabric.api.networking.v1.ServerPlayConnectionEvents;
import net.minecraft.registry.Registries;
import net.minecraft.registry.Registry;
import net.minecraft.server.MinecraftServer;
import net.minecraft.sound.SoundEvent;
import net.minecraft.util.Identifier;
import net.fabricmc.fabric.api.event.player.UseEntityCallback;
import net.fabricmc.fabric.api.event.player.UseItemCallback;
import net.minecraft.component.DataComponentTypes;
import net.minecraft.item.ItemStack;
import net.minecraft.sound.SoundCategory;
import net.minecraft.sound.SoundEvents;
import net.minecraft.text.Text;
import net.minecraft.entity.passive.VillagerEntity;
import net.minecraft.server.network.ServerPlayerEntity;
import net.minecraft.server.world.ServerWorld;
import net.minecraft.util.ActionResult;
import net.minecraft.util.Hand;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/**
 * EIV2 Spawn: точечный спавнер мобов для локации 1 (Эйвара II).
 * Заменяет датапачный spawner_tick/mли mob_spawn+land: точки, кап и таймер
 * респавна живут в config/eiv2spawn.json и обрабатываются в коде раз в секунду.
 * Стат/неймплейт/лут мобов по-прежнему ставит датапак eiv2 (инит командами ниже).
 * NPC-жители тоже живут в моде (NpcManager): датапак только рисует их GUI в storage.
 * Боссы — в моде (BossManager): спавн/AI/смерть/награды; в датапаке боссов больше нет.
 */
public class Eiv2Spawn implements ModInitializer {
    public static final String MOD_ID = "eiv2spawn";
    public static final Logger LOGGER = LoggerFactory.getLogger(MOD_ID);

    @Override
    public void onInitialize() {
        ModEntities.register();
        // v77: звук смерти Elden Ring-стиля (assets/eiv2spawn/sounds/death.ogg, синтезирован)
        Registry.register(Registries.SOUND_EVENT, Identifier.of(MOD_ID, "death"),
                SoundEvent.of(Identifier.of(MOD_ID, "death")));
        ServerTickEvents.END_SERVER_TICK.register(DeathManager::onServerTick); // v77: авто-возрождение через 2с
        CommandRegistrationCallback.EVENT.register((dispatcher, registryAccess, environment) ->
                Eiv2SpawnCommands.register(dispatcher));
        ServerTickEvents.END_SERVER_TICK.register(SpawnTicker::onServerTick);
        ServerTickEvents.END_SERVER_TICK.register(SpawnTicker::onPlayerRegenTick); // v71: реген 5%/с в моде (было в датапаке)
        ServerTickEvents.END_SERVER_TICK.register(NpcManager::onServerTick);
        ServerTickEvents.END_SERVER_TICK.register(DashSharpen::onServerTick);
        ServerTickEvents.END_SERVER_TICK.register(BossManager::onServerTick);
        ServerTickEvents.END_SERVER_TICK.register(PlayerStats::onServerTick); // v73 этап 2: статы игрока в моде
        CombatManager.register(); // v74 этап 3: бой в моде (урон/смерть/неймплейты/вамп)
        ServerTickEvents.END_SERVER_TICK.register(CombatManager::onServerTick);
        ServerTickEvents.END_SERVER_TICK.register(EventManager::onServerTick); // v85: набег + кровавая луна
        // v84: ПКМ по ванильному жителю-NPC (тег e2_npc) открывает GUI Эйвары вместо торговли
        UseEntityCallback.EVENT.register((player, world, hand, entity, hitResult) -> {
            if (hand == Hand.OFF_HAND) return ActionResult.PASS;
            if (!(entity instanceof VillagerEntity) || entity instanceof Eiv2NpcEntity) return ActionResult.PASS;
            if (!entity.getCommandTags().contains("e2_npc")) return ActionResult.PASS;
            if (world.isClient()) return ActionResult.PASS; // v86: клиентский слушатель в Eiv2SpawnClient откроет NpcScreen
            if (world instanceof ServerWorld sw && player instanceof ServerPlayerEntity sp) {
                NpcManager.openGuiForEntity(sw, sp, entity);
            }
            return ActionResult.SUCCESS;
        });
        // v85: свитки телепорта по ПКМ (главная площадь / выход из города у повозки)
        UseItemCallback.EVENT.register((player, world, hand) -> {
            ItemStack st0 = player.getStackInHand(hand);
            if (world.isClient) return ActionResult.PASS;
            if (!(player instanceof ServerPlayerEntity sp)) return ActionResult.PASS;
            ItemStack st = sp.getStackInHand(hand);
            if (st.isEmpty()) return ActionResult.PASS;
            String scr = "";
            try {
                var cd = st.get(DataComponentTypes.CUSTOM_DATA);
                if (cd != null) scr = cd.copyNbt().getString("e2_scroll");
            } catch (Throwable ignored) { }
            if (!"square".equals(scr) && !"exit".equals(scr)) return ActionResult.PASS;
            // v89: выход за город — точка 906/68/241 (по скриншоту F3 игрока); дальше по локации стоят мобы
            double tx = "square".equals(scr) ? 991.0 : 906.0;
            double ty = "square".equals(scr) ? 71.0 : 68.0;
            double tz = "square".equals(scr) ? 178.0 : 241.0;
            sp.requestTeleport(tx, ty, tz); // как /eiv2spawn tp в этом же моде
            if (!sp.isCreative() && !st.isEmpty()) st.decrement(1);
            try {
                sp.getWorld().playSound(null, sp.getX(), sp.getY(), sp.getZ(), SoundEvents.ENTITY_ENDERMAN_TELEPORT, SoundCategory.MASTER, 0.8f, 1.3f);
            } catch (Throwable ignored) { }
            sp.sendMessage(Text.literal("🌀 Свиток перенёс тебя " + ("square".equals(scr) ? "на главную площадь." : "к выходу из города.")).formatted(net.minecraft.util.Formatting.AQUA), false);
            return ActionResult.SUCCESS;
        });
        // v65: полный сброс персонажа при КАЖДОМ входе (JOIN — надёжный сигнал, в отличие от loadid датапака)
        ServerPlayConnectionEvents.JOIN.register((handler, sender, server) -> {
            var player = handler.player;
            server.execute(() -> fullResetOnJoin(server, player));
        });
        ServerLifecycleEvents.SERVER_STARTED.register(server -> {
          try {
            SpawnConfig.load(server);
            SpawnTicker.reset();
            NpcManager.reset();
            BossManager.reset();
            EventManager.reset(); // v85
            var world = server.getOverworld();
            if (world != null) {
                // v77: загрузка мира из RpgData (бывший main_load датапака, датапак удалён).
                // Команды с вызовами функций пропускаем — их логика теперь в моде.
                for (String cmd : RpgData.LOAD_CMDS) {
                    if (cmd.contains("function eiv2:")) continue;
                    runSilent(server, cmd);
                }
                runSilent(server, "scoreboard players set #spmode e2_state 1");
                runSilent(server, "gamerule keepInventory true"); // v93: смерть не выбивает вещи (авто-респавн без кнопки)
            }
          } catch (Throwable ex) {
            LOGGER.error("EIV2Spawn: SERVER_STARTED error", ex);
          }
        });
        ServerLifecycleEvents.SERVER_STOPPING.register(server -> {
            try {
                var world = server.getOverworld();
                if (world != null) {
                    runSilent(server, "scoreboard players set #spmode e2_state 0");
                }
            } catch (Exception ex) {
                LOGGER.warn("EIV2Spawn: failed to reset #spmode on stopping", ex);
            }
        });
    }

    /** Полный сброс персонажа при входе: инвентарь/броня/эффекты/еда в ноль, затем чистый старт датапака. */
    private static void fullResetOnJoin(net.minecraft.server.MinecraftServer server, net.minecraft.server.network.ServerPlayerEntity player) {
        try {
            if (player == null) return;
            try { player.getInventory().clear(); } catch (Throwable ignored) { }
            // эффекты сбрасывает player/init (effect clear @s) — там надёжнее, чем Java API
            try {
                player.getHungerManager().setFoodLevel(20);
                player.getHungerManager().setSaturationLevel(20.0f);
            } catch (Throwable ignored) { }
            var src = player.getCommandSource().withLevel(4).withSilent();
            server.getCommandManager().executeWithPrefix(src, "clear @s");
            // v77: инициализация персонажа из RpgData (бывший player/init датапака)
            for (String cmd : RpgData.INIT_CMDS) {
                if (cmd.contains("function eiv2:")) continue;
                server.getCommandManager().executeWithPrefix(src, cmd);
            }
            // v78: ядро персонажа ставим напрямую через API (независимо от команд) + стартовая звезда заточки
            try {
                PlayerStats.setScore(server, player, "e2_lvl", 1);
                PlayerStats.setScore(server, player, "e2_xp", 0);
                PlayerStats.setScore(server, player, "e2_need", 120);
                PlayerStats.setScore(server, player, "e2_money", 50);
                PlayerStats.setScore(server, player, "e2_cls", 0);
                PlayerStats.setScore(server, player, "e2_qstage", 0);
                PlayerStats.setScore(server, player, "e2_qprog", 0);
                PlayerStats.setScore(server, player, "e2_qneed", 0);
                PlayerStats.setScore(server, player, "e2_intro", 1); // v84: вводная сказка Млады в начале каждого захода
                PlayerStats.setScore(server, player, "e2_daily", 0); // v85: дело дня берётся у Млады заново за заход
                PlayerStats.setScore(server, player, "e2_dprog", 0);
                PlayerStats.setScore(server, player, "e2_recipes", 0);
                var w = server.getOverworld();
                if (w != null) NpcManager.giveToPlayer(w, player, "star_s", 1);
            } catch (Throwable ignored) { }
            server.getCommandManager().executeWithPrefix(src, "scoreboard players operation @s e2_loadid = #loadn e2_state");
            // v89: состояние фиксируем API поверх команд INIT (на мёртвом/креативном игроке команды
            // могли не сработать): выживание, неуязвимость снята, здоровье полное
            try {
                server.getCommandManager().executeWithPrefix(src, "gamemode survival @s");
                player.setInvulnerable(false);
                player.setHealth(player.getMaxHealth());
            } catch (Throwable ignored) { }
            NpcManager.ensureNow(server); // v79: NPC гарантировано стоят при заходе
        } catch (Throwable ex) {
            LOGGER.error("EIV2Spawn: full reset on join failed", ex);
        }
    }

    /** Тихий запуск команды от лица сервера: ничего не печатается в чат и лог. */
    public static void runSilent(MinecraftServer server, String command) {
        try {
            server.getCommandManager().executeWithPrefix(server.getCommandSource().withSilent(), command);
        } catch (Throwable ex) {
            LOGGER.error("EIV2Spawn: command failed: " + command, ex);
        }
    }
}
