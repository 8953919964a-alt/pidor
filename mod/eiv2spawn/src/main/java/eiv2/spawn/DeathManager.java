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
            if (p.age < 40) { PENDING.remove(id); continue; } // v93: только зашёл/респавнулся — сначала отработает инит при входе, иначе DeathManager успевал убить игрока в момент загрузки
            if (p.getHealth() <= 0.0F) {
                Long at = PENDING.get(id);
                if (at == null) {
                    PENDING.put(id, tick + 60); // v85/v89: 3 секунды чёрного экрана
                    Eiv2Spawn.LOGGER.info("EIV2Spawn: death detected {} hp={} creative={} spectator={}",
                            p.getName().getString(), p.getHealth(), p.isCreative(), p.isSpectator());
                    // v89: /kill ставит health=0 напрямую, без die(): смерти не наступает, экран не открывается,
                    // игрок остаётся «живым» с нулём HP. Доводим до настоящей смерти уроном (в креативе
                    // игнорируется — там оживит respawnPlayer ниже по таймеру).
                    Eiv2Spawn.runSilent(server, "damage " + p.getName().getString() + " 1000000");
                    Eiv2Spawn.runSilent(server, "playsound eiv2spawn:death master " + p.getName().getString());
                } else if (tick >= at) {
                    // v92: pending снимаем ТОЛЬКО после успешного респавна; при ошибке — повтор через секунду
                    // (раньше один сбой respawnPlayer оставлял игрока на чёрном экране на минуту+)
                    try {
                        var np = server.getPlayerManager().respawnPlayer(p, false, Entity.RemovalReason.KILLED);
                        // v91: состояние НОВОГО игрока после респавна приводим как при входе — иначе после
                        // первой смерти игрок может остаться в странном режиме/без урона
                        if (np != null) {
                            try {
                                np.setInvulnerable(false);
                                np.setHealth(np.getMaxHealth());
                            } catch (Throwable ignored) { }
                            Eiv2Spawn.runSilent(server, "gamemode survival " + np.getName().getString());
                            Eiv2Spawn.LOGGER.info("EIV2Spawn: respawned {} hp={}/{} creative={} spectator={}",
                                    np.getName().getString(), np.getHealth(), np.getMaxHealth(), np.isCreative(), np.isSpectator());
                            PENDING.remove(id);
                        } else {
                            Eiv2Spawn.LOGGER.warn("EIV2Spawn: respawnPlayer returned null for {}", p.getName().getString());
                            PENDING.put(id, tick + 20);
                        }
                        NpcManager.ensureNow(server); // v79: NPC на месте после смерти
                    } catch (Throwable ex) {
                        Eiv2Spawn.LOGGER.error("EIV2Spawn: auto-respawn failed, will retry", ex);
                        try { p.setHealth(p.getMaxHealth()); } catch (Throwable ignored) { }
                        PENDING.put(id, tick + 20);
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
