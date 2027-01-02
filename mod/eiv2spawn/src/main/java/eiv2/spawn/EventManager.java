package eiv2.spawn;

import net.minecraft.entity.Entity;
import net.minecraft.entity.LivingEntity;
import net.minecraft.entity.attribute.EntityAttributes;
import net.minecraft.server.MinecraftServer;
import net.minecraft.server.network.ServerPlayerEntity;
import net.minecraft.server.world.ServerWorld;
import net.minecraft.util.math.BlockPos;

import java.util.Random;

/**
 * v85: события мира.
 * 1) Набег на город: раз в час (72000 тиков), если игрок в городе (центр 991,178,
 *    радиус 70) — 30 мобов уровня игрока+1 спавнятся кольцом вокруг площади
 *    по одному в 2 секунды, бой длится минуту.
 * 2) Кровавая луна: по расписанию, примерно раз в полчаса, длится 3 минуты. Ночь + красная
 *    тонировка (клиент, AzerusHud по e2_bloodmoon), мобы/боссы +30% HP и +40%
 *    атаки (SpawnTicker спавн + бафф загруженных), награды x2 (Combat/Boss),
 *    бонус-дроп звёзд.
 */
public class EventManager {
    public static final double CX = 991, CZ = 178;
    private static long tick = 0;
    private static final Random RNG = new Random();

    // набег
    private static boolean raidActive = false;
    private static long raidEndTick = 0;
    private static long lastRaidSpawnTick = 0;
    private static long nextRaidAllowed = 72000;
    private static int raidSpawned = 0;
    private static int raidLvl = 2;

    // кровавая луна
    private static boolean bloodMoon = false;
    private static long bloodEndTick = 0;
    private static long nextMoonRoll = 1200;

    public static boolean bloodMoonActive() { return bloodMoon; }
    public static boolean raidActive() { return raidActive; }

    public static void reset() {
        tick = 0;
        raidActive = false;
        bloodMoon = false;
        raidSpawned = 0;
        nextRaidAllowed = 72000;
        nextMoonRoll = (10 + RNG.nextInt(11)) * 1200L; // v86: первая луна через 10-20 мин после старта
    }

    public static void onServerTick(MinecraftServer server) {
        ServerWorld world = server.getOverworld();
        if (world == null) return;
        tick++;
        try {
            if (tick % 20 == 0) syncFlags(server, world);

            if (!bloodMoon && tick >= nextMoonRoll) startBloodMoon(server, world); // v86: без ролла — по расписанию
            if (bloodMoon && tick >= bloodEndTick) endBloodMoon(server, world);

            if (!raidActive && tick >= nextRaidAllowed && tick % 1200 == 0) {
                ServerPlayerEntity inCity = playerInCity(server);
                if (inCity != null) startRaid(server, world, inCity);
            }
            if (raidActive) {
                if (raidSpawned < 30 && tick - lastRaidSpawnTick >= 40) {
                    lastRaidSpawnTick = tick;
                    if (spawnRaidMob(server, world)) raidSpawned++;
                }
                if (tick >= raidEndTick) finishRaid(server, world);
            }
        } catch (Throwable ex) {
            Eiv2Spawn.LOGGER.error("EIV2Spawn: EventManager error", ex);
        }
    }

    // ---------- общие ----------

    private static boolean inCity(ServerPlayerEntity p) {
        double dx = p.getX() - CX, dz = p.getZ() - CZ;
        return dx * dx + dz * dz <= 70.0 * 70.0;
    }

    private static ServerPlayerEntity playerInCity(MinecraftServer server) {
        for (ServerPlayerEntity p : server.getPlayerManager().getPlayerList()) {
            if (inCity(p)) return p;
        }
        return null;
    }

    /** Флаги для клиента (HUD): луна/набег/осталось мобов набега. */
    private static void syncFlags(MinecraftServer server, ServerWorld world) {
        int alive = raidActive ? countRaidMobs(world) : 0;
        int left = raidActive ? alive + Math.max(0, 30 - raidSpawned) : 0;
        for (ServerPlayerEntity p : server.getPlayerManager().getPlayerList()) {
            PlayerStats.setScore(server, p, "e2_bloodmoon", bloodMoon ? 1 : 0);
            PlayerStats.setScore(server, p, "e2_raid", raidActive ? 1 : 0);
            PlayerStats.setScore(server, p, "e2_raidleft", left);
        }
    }

    private static int countRaidMobs(ServerWorld world) {
        int n = 0;
        for (Entity e : world.iterateEntities()) {
            if (e.getCommandTags().contains("e2pt_raid")) n++;
        }
        return n;
    }

    private static int groundY(ServerWorld world, int x, int z) {
        for (int y = 80; y >= 50; y--) {
            BlockPos feet = new BlockPos(x, y, z);
            if (world.getBlockState(feet).isAir() && world.getBlockState(feet.up()).isAir()
                    && !world.getBlockState(feet.down()).isAir()) return y;
        }
        return 71;
    }

    // ---------- набег ----------

    private static void startRaid(MinecraftServer server, ServerWorld world, ServerPlayerEntity starter) {
        raidActive = true;
        raidSpawned = 0;
        lastRaidSpawnTick = tick - 40; // первый моб — сразу при старте
        raidEndTick = tick + 1200;
        raidLvl = Math.max(1, PlayerStats.getScore(server, starter, "e2_lvl")) + 1;
        Eiv2Spawn.runSilent(server, "execute positioned 991 72 178 run tellraw @a[distance=..90] [{\\\"text\\\":\\\"⚔ НАБЕГ НА ГОРОД! Твари идут со всех сторон (ур. " + raidLvl + "). Продержись минуту!\\\",\\\"color\\\":\\\"red\\\",\\\"bold\\\":true}]");
        Eiv2Spawn.runSilent(server, "execute positioned 991 72 178 run playsound minecraft:event.raid.horn master @a[distance=..90] ~ ~ ~ 1 1");
        Eiv2Spawn.LOGGER.info("EIV2Spawn: city raid started (lvl {})", raidLvl);
    }

    private static boolean spawnRaidMob(MinecraftServer server, ServerWorld world) {
        try {
            // шаблон: случайная обычная точка уровня набега (резервуарная выборка), иначе ближайший уровень
            SpawnConfig.Point tpl = null;
            int seen = 0;
            for (SpawnConfig.Point p : SpawnConfig.config.points) {
                if (p.elite || p.lvl != raidLvl) continue;
                seen++;
                if (RNG.nextInt(seen) == 0) tpl = p;
            }
            if (tpl == null) {
                int bestDiff = Integer.MAX_VALUE;
                seen = 0;
                for (SpawnConfig.Point p : SpawnConfig.config.points) {
                    if (p.elite) continue;
                    int diff = Math.abs(p.lvl - raidLvl);
                    if (diff < bestDiff) { bestDiff = diff; tpl = p; seen = 1; }
                    else if (diff == bestDiff) { seen++; if (RNG.nextInt(seen) == 0) tpl = p; }
                }
            }
            if (tpl == null) return false;
            double ang = RNG.nextDouble() * Math.PI * 2;
            double rad = 16 + RNG.nextDouble() * 12;
            int sx = (int) Math.floor(CX + Math.cos(ang) * rad);
            int sz = (int) Math.floor(CZ + Math.sin(ang) * rad);
            SpawnConfig.Point rp = copyPoint(tpl);
            rp.key = "raid";
            rp.x = sx;
            rp.z = sz;
            rp.y = groundY(world, sx, sz);
            rp.drop = 0;
            rp.pack = 1;
            rp.cap = 99;
            double f = raidLvl / (double) Math.max(1, tpl.lvl); // мобы набега — уровень игрока+1: статы масштабируем
            rp.lvl = raidLvl;
            rp.hp = tpl.hp * f;
            rp.pd = tpl.pd * f;
            return SpawnTicker.spawnCustom(server, world, rp);
        } catch (Throwable ex) {
            Eiv2Spawn.LOGGER.error("EIV2Spawn: raid spawn failed", ex);
            return false;
        }
    }

    private static SpawnConfig.Point copyPoint(SpawnConfig.Point t) {
        SpawnConfig.Point p = new SpawnConfig.Point();
        p.mob = t.mob; p.typeId = t.typeId; p.name = t.name; p.lvl = t.lvl;
        p.hp = t.hp; p.pd = t.pd; p.md = t.md; p.arm = t.arm; p.spd = t.spd; p.scale = t.scale;
        p.elite = false; p.hand = t.hand; p.chest = t.chest; p.helmet = t.helmet;
        p.x = t.x; p.y = t.y; p.z = t.z; p.cap = t.cap; p.trigger = t.trigger;
        p.respawn = t.respawn; p.drop = t.drop; p.pack = t.pack; p.radius = t.radius;
        return p;
    }

    private static void finishRaid(MinecraftServer server, ServerWorld world) {
        raidActive = false;
        nextRaidAllowed = tick + 72000;
        int alive = countRaidMobs(world);
        boolean repelled = raidSpawned >= 30 && alive == 0;
        if (repelled) {
            for (ServerPlayerEntity p : server.getPlayerManager().getPlayerList()) {
                if (inCity(p)) {
                    PlayerStats.setScore(server, p, "e2_money", PlayerStats.getScore(server, p, "e2_money") + 25);
                }
            }
            Eiv2Spawn.runSilent(server, "execute positioned 991 72 178 run tellraw @a[distance=..90] [{\\\"text\\\":\\\"✔ Набег отбит! Город устоял. (+25 монет защитникам)\\\",\\\"color\\\":\\\"gold\\\",\\\"bold\\\":true}]");
        } else {
            Eiv2Spawn.runSilent(server, "execute positioned 991 72 178 run tellraw @a[distance=..90] [{\\\"text\\\":\\\"Набег окончен. В городе ещё осталось тварей: " + alive + "\\\",\\\"color\\\":\\\"yellow\\\"}]");
        }
        Eiv2Spawn.runSilent(server, "execute positioned 991 72 178 run playsound minecraft:ui.toast.challenge_complete master @a[distance=..90] ~ ~ ~ 0.8 1");
        Eiv2Spawn.LOGGER.info("EIV2Spawn: city raid finished spawned={} alive={}", raidSpawned, alive);
        raidSpawned = 0;
    }

    // ---------- кровавая луна ----------

    private static void startBloodMoon(MinecraftServer server, ServerWorld world) {
        bloodMoon = true;
        bloodEndTick = tick + 3600;
        buffLoadedMobs(world, 1.3, 1.4);
        Eiv2Spawn.runSilent(server, "time set midnight");
        Eiv2Spawn.runSilent(server, "weather clear");
        Eiv2Spawn.runSilent(server, "tellraw @a [{\\\"text\\\":\\\"🌕 КРОВАВАЯ ЛУНА взошла! Твари и боссы сильнее (+30% HP, +40% атаки), награды и дроп x2. Продержится 3 минуты.\\\",\\\"color\\\":\\\"red\\\",\\\"bold\\\":true}]");
        Eiv2Spawn.runSilent(server, "playsound minecraft:entity.elder_guardian.curse master @a ~ ~ ~ 1 0.7");
        Eiv2Spawn.LOGGER.info("EIV2Spawn: blood moon started");
    }

    private static void endBloodMoon(MinecraftServer server, ServerWorld world) {
        buffLoadedMobs(world, 1.0 / 1.3, 1.0 / 1.4);
        bloodMoon = false;
        nextMoonRoll = tick + (25 + RNG.nextInt(11)) * 1200L; // v86: следующая через 25-35 мин
        Eiv2Spawn.runSilent(server, "time set day");
        Eiv2Spawn.runSilent(server, "tellraw @a [{\\\"text\\\":\\\"Кровавая луна угасла.\\\",\\\"color\\\":\\\"gray\\\"}]");
        Eiv2Spawn.LOGGER.info("EIV2Spawn: blood moon ended");
    }

    /** Бафф/дебафф загруженных мобов и боссов (атрибуты). factorHp/factorAtk >1 — усиление. */
    private static void buffLoadedMobs(ServerWorld world, double factorHp, double factorAtk) {
        try {
            for (Entity e : world.iterateEntities()) {
                if (!(e instanceof LivingEntity le)) continue;
                if (!e.getCommandTags().contains("e2_mob")) continue;
                var atk = le.getAttributeInstance(EntityAttributes.ATTACK_DAMAGE);
                if (atk != null) atk.setBaseValue(atk.getBaseValue() * factorAtk);
                var hp = le.getAttributeInstance(EntityAttributes.MAX_HEALTH);
                if (hp != null && hp.getBaseValue() > 0) {
                    double nm = hp.getBaseValue() * factorHp;
                    hp.setBaseValue(nm);
                    le.setHealth((float) Math.min(le.getHealth() * factorHp, nm));
                }
            }
        } catch (Throwable ex) {
            Eiv2Spawn.LOGGER.error("EIV2Spawn: blood moon buff error", ex);
        }
    }
}
