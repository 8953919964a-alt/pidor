package eiv2.spawn;

import net.minecraft.entity.Entity;
import net.minecraft.server.MinecraftServer;
import net.minecraft.server.network.ServerPlayerEntity;
import net.minecraft.util.math.Vec3d;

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
    private static final Map<UUID, Long> WATCH = new HashMap<>(); // v98: uuid -> конец наблюдения после респавна
    private static long tick = 0;

    /** v103: включить наблюдение за игроком (и для join-respawn из Eiv2Spawn). */
    public static void watchPlayer(ServerPlayerEntity p) {
        WATCH.put(p.getUuid(), tick + 260);
    }

    public static void onServerTick(MinecraftServer server) {
        tick++;
        var players = server.getPlayerManager().getPlayerList();
        for (ServerPlayerEntity p : players) {
            UUID id = p.getUuid();
            // v98: наблюдение 12 c после респавна — раз в секунду полное состояние; если режим/полёт грязные — форсим survival.
            // Жалоба на v97: после смерти «не может ничего, вещи не подбираются, мобы не агрятся» при чистом респавне в логе.
            Long watchEnd = WATCH.get(id);
            if (watchEnd != null && tick % 20 == 0) {
                try {
                    var ab = p.getAbilities();
                    boolean dirty = p.isCreative() || p.isSpectator() || ab.flying || ab.allowFlying || ab.creativeMode || !p.isAlive() || p.isDead() || p.isRemoved();
                    int nearMobs = 0;
                    var ww = server.getOverworld();
                    if (ww != null) {
                        for (Entity e : ww.iterateEntities()) {
                            if (e.getCommandTags().contains("e2_mob") && e.squaredDistanceTo(p) <= 256.0) nearMobs++;
                        }
                    }
                    Eiv2Spawn.LOGGER.info("EIV2Spawn: post-respawn watch {} hp={} creative={} spectator={} flying={} allowFlying={} abCreative={} alive={} dead={} removed={} pos={},{},{} mobsNear16={}{}",
                            p.getName().getString(), p.getHealth(), p.isCreative(), p.isSpectator(),
                            ab.flying, ab.allowFlying, ab.creativeMode, p.isAlive(), p.isDead(), p.isRemoved(),
                            (int) p.getX(), (int) p.getY(), (int) p.getZ(), nearMobs,
                            dirty ? " *** DIRTY -> forceSurvival" : "");
                    if (dirty) Eiv2Spawn.forceSurvival(server, p);
                } catch (Throwable ex) {
                    Eiv2Spawn.LOGGER.error("EIV2Spawn: post-respawn watch failed", ex);
                    WATCH.remove(id);
                }
            }
            if (p.age < 40) { PENDING.remove(id); continue; } // v93: только зашёл/респавнулся — сначала отработает инит при входе, иначе DeathManager успевал убить игрока в момент загрузки
            if (p.getHealth() > 0.0F && (p.isDead() || !p.isAlive())) { // v99: «зомби» — hp>0, но флаг dead стоит (загрузился мёртвым / оживили setHealth): гоним в обычный респавн-флоу ниже
                Eiv2Spawn.LOGGER.warn("EIV2Spawn: zombie-dead player {} hp={} alive={} dead={} -> setHealth 0, DeathManager will respawn properly",
                        p.getName().getString(), p.getHealth(), p.isAlive(), p.isDead());
                p.setHealth(0.0F);
            }
            if (p.getHealth() > 0.0F && p.getY() < -32.0 && !p.isSpectator()) { // v97: провалился/улетел под мир — на площадь, а не в пустоту
                Eiv2Spawn.LOGGER.warn("EIV2Spawn: player {} below world y={}, rescuing to square", p.getName().getString(), (int) p.getY());
                p.requestTeleport(991.5, 72.0, 178.5);
                p.setVelocity(Vec3d.ZERO);
                p.fallDistance = 0F;
                PENDING.remove(id);
                continue;
            }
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
                            Eiv2Spawn.forceSurvival(server, np); // v97: API + сброс полёта пакетом, как при входе
                            try { // v103: обработчик сети обязан смотреть именно в np, иначе движение/клики идут в старую сущность
                                if (np.networkHandler != null && np.networkHandler.player != np) {
                                    Eiv2Spawn.LOGGER.warn("EIV2Spawn: handler.player pointed elsewhere after respawn, fixing to np");
                                    np.networkHandler.player = np;
                                }
                            } catch (Throwable ignored) { }
                            Eiv2Spawn.LOGGER.info("EIV2Spawn: respawned {} hp={}/{} creative={} spectator={} flying={} allowFlying={} pos={},{},{}",
                                    np.getName().getString(), np.getHealth(), np.getMaxHealth(), np.isCreative(), np.isSpectator(),
                                    np.getAbilities().flying, np.getAbilities().allowFlying,
                                    (int) np.getX(), (int) np.getY(), (int) np.getZ());
                            WATCH.put(id, tick + 260); // v98: 13 c наблюдения за состоянием после респавна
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
        if (!WATCH.isEmpty()) {
            Iterator<UUID> wit = WATCH.keySet().iterator();
            while (wit.hasNext()) {
                UUID id = wit.next();
                boolean online = false;
                for (ServerPlayerEntity p : players) if (p.getUuid().equals(id)) { online = true; break; }
                if (!online || tick > WATCH.getOrDefault(id, 0L)) wit.remove();
            }
        }
    }
}
