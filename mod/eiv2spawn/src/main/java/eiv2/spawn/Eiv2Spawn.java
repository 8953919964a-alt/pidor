package eiv2.spawn;

import net.fabricmc.api.ModInitializer;
import net.fabricmc.fabric.api.command.v2.CommandRegistrationCallback;
import net.fabricmc.fabric.api.event.lifecycle.v1.ServerLifecycleEvents;
import net.fabricmc.fabric.api.event.lifecycle.v1.ServerTickEvents;
import net.fabricmc.fabric.api.event.player.UseItemCallback;
import net.minecraft.server.MinecraftServer;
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
        CommandRegistrationCallback.EVENT.register((dispatcher, registryAccess, environment) ->
                Eiv2SpawnCommands.register(dispatcher));
        ServerTickEvents.END_SERVER_TICK.register(SpawnTicker::onServerTick);
        ServerTickEvents.END_SERVER_TICK.register(NpcManager::onServerTick);
        ServerTickEvents.END_SERVER_TICK.register(DashSharpen::onServerTick);
        ServerTickEvents.END_SERVER_TICK.register(BossManager::onServerTick);
        UseItemCallback.EVENT.register(DashSharpen::onUseItem);
        ServerLifecycleEvents.SERVER_STARTED.register(server -> {
          try {
            SpawnConfig.load(server);
            SpawnTicker.reset();
            NpcManager.reset();
            BossManager.reset();
            var world = server.getOverworld();
            if (world != null) {
                // Датапак eiv2 видит флаг и отключает свой spawner_tick.
                runSilent(server, "scoreboard players set #spmode e2_state 1");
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

    /** Тихий запуск команды от лица сервера: ничего не печатается в чат и лог. */
    public static void runSilent(MinecraftServer server, String command) {
        try {
            server.getCommandManager().executeWithPrefix(server.getCommandSource().withSilent(), command);
        } catch (Throwable ex) {
            LOGGER.error("EIV2Spawn: command failed: " + command, ex);
        }
    }
}
