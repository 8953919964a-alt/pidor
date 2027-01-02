package eiv2.spawn;

import net.minecraft.entity.Entity;
import net.minecraft.server.MinecraftServer;
import net.minecraft.server.network.ServerPlayerEntity;

import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.UUID;

/**
 * v77: смерть a la Elden Ring. Игрок умирает — мод сразу играет глубокий звук смерти,
 * клиент показывает чёрный экран «ВЫ ПОГИБЛИ» (DeathScreen), через 3 секунды сервер
 * сам возрождает игрока без кнопки «Возродиться».
 */
public class DeathManager {
    private static final Map<UUID, Long> PENDING = new HashMap<>();
    private static long tick = 0;

    public static void onServerTick(MinecraftServer server) {
        tick++;
        var players = server.getPlayerManager().getPlayerList();
        for (ServerPlayerEntity p : players) {
            UUID id = p.getUuid();
            if (p.getHealth() <= 0.0F) {
                Long at = PENDING.get(id);
                if (at == null) {
                    PENDING.put(id, tick + 60); // v85/v89: 3 секунды чёрного экрана
                    // v89: /kill ставит health=0 напрямую, без die(): смерти не наступает, экран не открывается,
                    // игрок остаётся «живым» с нулём HP. Доводим до настоящей смерти уроном (в креативе
                    // игнорируется — там оживит respawnPlayer ниже по таймеру).
                    try { p.damage(p.getDamageSources().genericKill(), 1.0e7f); } catch (Throwable ignored) { }
                    Eiv2Spawn.runSilent(server, "playsound eiv2spawn:death master " + p.getName().getString());
                } else if (tick >= at) {
                    PENDING.remove(id);
                    try {
                        server.getPlayerManager().respawnPlayer(p, false, Entity.RemovalReason.KILLED);
                        NpcManager.ensureNow(server); // v79: NPC на месте после смерти
                    } catch (Throwable ex) {
                        Eiv2Spawn.LOGGER.error("EIV2Spawn: auto-respawn failed", ex);
                    }
                }
            } else {
                PENDING.remove(id);
            }
        }
        if (!PENDING.isEmpty()) {
            Iterator<UUID> it = PENDING.keySet().iterator();
            while (it.hasNext()) {
                UUID id = it.next();
                boolean online = false;
                for (ServerPlayerEntity p : players) if (p.getUuid().equals(id)) { online = true; break; }
                if (!online) it.remove();
            }
        }
    }
}
