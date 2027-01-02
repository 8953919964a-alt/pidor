package eiv2.spawn;

import net.minecraft.entity.Entity;
import net.minecraft.entity.EntityType;
import net.minecraft.entity.EquipmentSlot;
import net.minecraft.entity.LivingEntity;
import net.minecraft.entity.SpawnReason;
import net.minecraft.entity.attribute.EntityAttribute;
import net.minecraft.entity.attribute.EntityAttributes;
import net.minecraft.entity.effect.StatusEffectInstance;
import net.minecraft.entity.effect.StatusEffects;
import net.minecraft.entity.mob.SlimeEntity;
import net.minecraft.item.ItemStack;
import net.minecraft.nbt.NbtCompound;
import net.minecraft.registry.Registries;
import net.minecraft.registry.entry.RegistryEntry;
import net.minecraft.scoreboard.ScoreHolder;
import net.minecraft.server.MinecraftServer;
import net.minecraft.server.world.ServerWorld;
import net.minecraft.text.Text;
import net.minecraft.util.Formatting;
import net.minecraft.util.Identifier;
import net.minecraft.block.LeavesBlock;
import net.minecraft.util.math.BlockPos;
import net.minecraft.util.math.Vec3d;

import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Set;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.UUID;

/**
 * Спавн раз в секунду одним проходом по сущностям мира (вместо сотен селекторов в датапаке).
 * Семантика 1-в-1 с датапаком: игрок >32 — таймер сброшен; <=32 — лиш-баки домой;
 * <=trigger — кап/таймер/спавн; не спавнить на голову игроку (<=7).
 */
public class SpawnTicker {
    private static int tickCounter = 0;
    public static int lastAliveCount = 0;
    // защита от урона падения у свежезаспавненных (падают с drop высоты, как в датапаке)
    private static final Map<UUID, Integer> fallGuard = new HashMap<>();
    // свои мобы по UUID: скан мира на 38k сущностей каждый тик — главный тормоз сервера
    private static final Set<UUID> TRACKED = new HashSet<>();
    // v95: поштучный респавн — очередь моментов воскрешения на точку + живое число мобов с прошлого тика
    private static final Map<String, ArrayDeque<Long>> RESPAWN_QUEUE = new HashMap<>();
    private static final Map<String, Integer> PREV_ALIVE = new HashMap<>();

    public static void reset() {
        tickCounter = 0;
        lastAliveCount = 0;
        fallGuard.clear();
        TRACKED.clear();
        RESPAWN_QUEUE.clear();
        PREV_ALIVE.clear();
    }

    /** Пассивная регенерация игрока: 3% макс. HP в секунду (0.15% за тик). v71/v109 (было 5%). */
    public static void onPlayerRegenTick(MinecraftServer server) {
        for (var p : server.getPlayerManager().getPlayerList()) {
            if (!p.isAlive() || p.isSpectator() || p.isCreative()) continue; // v89
            float max = p.getMaxHealth();
            if (max <= 0f || p.getHealth() >= max) continue;
            p.heal(max * 0.0015f); // v109: 3%/с
        }
    }

    public static void onServerTick(MinecraftServer server) {
        ServerWorld world = server.getOverworld();
        if (world == null) return;

        try {
        // каждый тик: обнуляем fallDistance у падающих новичков
        if (!fallGuard.isEmpty()) {
            Iterator<Map.Entry<UUID, Integer>> it = fallGuard.entrySet().iterator();
            while (it.hasNext()) {
                Map.Entry<UUID, Integer> e = it.next();
                Entity ent = world.getEntity(e.getKey());
                if (ent == null) {
                    it.remove();
                } else if (e.getValue() <= 0) {
                    ent.removeCommandTag("e2fall");
                    it.remove();
                } else {
                    ent.fallDistance = 0F;
                    e.setValue(e.getValue() - 1);
                }
            }
        }
        } catch (Throwable ex) {
            Eiv2Spawn.LOGGER.error("EIV2Spawn: fallGuard error", ex);
        }

        // чистка легаси: каждые 10 сек по загруженным сущностям (v81: всегда, а не только первую минуту —
        // иначе старые мобы дочищались лишь в окрестностях спавна при входе, а в дальних чанках оставались).
        // Свежие спавны мода в TRACKED и не трогаются; пережившие рестарт/выгрузку пачки (e2pt_<актуальная
        // точка>) усыновляются в TRACKED; мобы старых точек (город v78 и т.п.) удаляются при загрузке их чанка.
        try {
            int st = server.getTicks();
            if (st > 0 && st % 200 == 0) {
                Set<String> curKeys = new HashSet<>();
                for (SpawnConfig.Point p : SpawnConfig.config.points) curKeys.add(p.key);
                List<Entity> stale = new ArrayList<>();
                Map<String, Integer> census = new HashMap<>();
                int adopted = 0;
                for (Entity ent : world.iterateEntities()) {
                    if (st < 1200) census.merge(ent.getType().toString(), 1, Integer::sum);
                    var tags = ent.getCommandTags();
                    if (tags.contains("e2_boss_lbl")) { stale.add(ent); continue; }
                    if (!tags.contains("e2_mob") || tags.contains("e2_boss")) continue;
                    if (TRACKED.contains(ent.getUuid())) continue;
                    String pt = null;
                    for (String t : tags) if (t.startsWith("e2pt_")) { pt = t.substring(5); break; }
                    boolean typeOk = false; // v109: тело не того типа, что в конфиге точки (старая ведьма Стража маяка) — в утиль
                    if (pt != null) {
                        SpawnConfig.Point cfgPt = SpawnConfig.byKey(pt);
                        Identifier wantMob = cfgPt == null || cfgPt.mob == null ? null : Identifier.tryParse(cfgPt.mob);
                        typeOk = wantMob != null && Registries.ENTITY_TYPE.getId(ent.getType()).equals(wantMob);
                    }
                    if (pt != null && curKeys.contains(pt) && typeOk) { TRACKED.add(ent.getUuid()); adopted++; }
                    else stale.add(ent);
                }
                if (st == 200) {
                    StringBuilder sb = new StringBuilder();
                    census.entrySet().stream().sorted((a, b) -> b.getValue() - a.getValue()).limit(8)
                            .forEach(en -> sb.append(en.getKey()).append("=").append(en.getValue()).append(" "));
                    Eiv2Spawn.LOGGER.warn("EIV2Spawn: entity census top: " + sb);
                }
                for (Entity ent : stale) ent.discard();
                if (!stale.isEmpty()) Eiv2Spawn.LOGGER.info("EIV2Spawn: cleaned {} stale mobs", stale.size());
                if (adopted > 0) Eiv2Spawn.LOGGER.info("EIV2Spawn: adopted {} pack mobs into tracking", adopted);
            }
        } catch (Throwable ex) {
            Eiv2Spawn.LOGGER.error("EIV2Spawn: join mob cleanup error", ex);
        }

        tickCounter++;
        if (tickCounter % 20 != 0) return;
        if (SpawnConfig.config.points.isEmpty()) return;

        Map<String, List<Entity>> byPoint = new HashMap<>();
      try {
        Iterator<UUID> tit = TRACKED.iterator();
        while (tit.hasNext()) {
            Entity ent = world.getEntity(tit.next());
            if (ent == null || ent.isRemoved()) { tit.remove(); continue; }
            for (String tag : ent.getCommandTags()) {
                if (tag.startsWith("e2pt_")) {
                    byPoint.computeIfAbsent(tag.substring(5), k -> new ArrayList<>()).add(ent);
                }
            }
        }
        int alive = 0;
        for (List<Entity> l : byPoint.values()) alive += l.size();
        lastAliveCount = alive;
      } catch (Throwable ex) {
        Eiv2Spawn.LOGGER.error("EIV2Spawn: entity scan error", ex);
        return;
      }

        for (SpawnConfig.Point p : SpawnConfig.config.points) {
          try {
            double best = Double.MAX_VALUE;
            for (var player : world.getPlayers(player -> true)) {
                double dx = player.getX() - p.x;
                double dy = player.getY() - p.y;
                double dz = player.getZ() - p.z;
                double d2 = dx * dx + dy * dy + dz * dz;
                if (d2 < best) best = d2;
            }
            if (best == Double.MAX_VALUE) continue;

            List<Entity> mobs = byPoint.getOrDefault(p.key, List.of());
            if (best > 32.0 * 32.0) {
                // v95: игрок далеко — расписание забываем (при возврате пачка заполнится сразу), счётчик смертей синхронизируем
                ArrayDeque<Long> farQ = RESPAWN_QUEUE.get(p.key);
                if (farQ != null) farQ.clear();
                PREV_ALIVE.put(p.key, mobs.size());
                continue;
            }

            boolean leashed = false;
            for (Entity m : mobs) {
                double dx = m.getX() - p.x;
                double dy = m.getY() - p.y;
                double dz = m.getZ() - p.z;
                if (dx * dx + dy * dy + dz * dz > 30.0 * 30.0) { // v79: поводок 30 блоков (было 20)
                    leashBack(p, m);
                    leashed = true;
                }
            }
            if (leashed) {
                for (Entity m : mobs) setScore(server, m, "e2_lasthp", -1);
            }

            // v95: ПОШТУЧНЫЙ респавн. Каждый убитый моб получает своё расписание: воскреснет через p.respawn
            // секунд после СВОЕЙ смерти (убил одного — он через 30 c; убил ещё двух позже — те через 30 c после
            // своих смертей). Расписание длиннее текущего дефицита (cap - живые) обрезается.
            long now = server.getTicks();
            ArrayDeque<Long> queue = RESPAWN_QUEUE.computeIfAbsent(p.key, k -> new ArrayDeque<>());
            int aliveNow = mobs.size();
            int prevAlive = PREV_ALIVE.getOrDefault(p.key, aliveNow);
            if (aliveNow < prevAlive) {
                for (int i = 0; i < prevAlive - aliveNow; i++) queue.addLast(now + p.respawn * 20L);
            }
            PREV_ALIVE.put(p.key, aliveNow);
            while (queue.size() > Math.max(0, p.cap - aliveNow)) queue.removeLast();

            double trig = Math.min(32.0, p.trigger + 8.0); // v65: спавн раньше — пачки не оставались пустыми вплотную
            if (best > trig * trig) continue; // в полосе trig..32 расписание копится, спавн — при входе в триггер
            if (aliveNow >= p.cap) continue;

            if (!queue.isEmpty()) {
                while (!queue.isEmpty() && queue.peekFirst() <= now && aliveNow < p.cap) {
                    queue.pollFirst();
                    double ox = (Math.random() * 2.0 - 1.0) * (p.radius > 0 ? p.radius : 4.0);
                    double oz = (Math.random() * 2.0 - 1.0) * (p.radius > 0 ? p.radius : 4.0);
                    if (spawnAt(server, world, p, ox, oz)) {
                        aliveNow++;
                        PREV_ALIVE.put(p.key, aliveNow);
                        Eiv2Spawn.LOGGER.info("EIV2Spawn: respawned mob {} ({}/{})", p.key, aliveNow, p.cap);
                    } else {
                        queue.addLast(now + 100L); // не встал — повтор через 5 c
                    }
                }
            } else {
                // расписания нет (первый спавн точки / вернулись издалека) — заполнить пачку сразу, как раньше
                int want = Math.max(1, p.pack);
                boolean anySpawned = false;
                double rad = p.radius > 0 ? p.radius : 4.0;
                for (int i = 0; i < want && aliveNow < p.cap; i++) {
                    double ox = (Math.random() * 2.0 - 1.0) * rad;
                    double oz = (Math.random() * 2.0 - 1.0) * rad;
                    if (spawnAt(server, world, p, ox, oz)) { anySpawned = true; aliveNow++; }
                }
                if (anySpawned) {
                    PREV_ALIVE.put(p.key, aliveNow);
                    Eiv2Spawn.LOGGER.info("EIV2Spawn: spawned pack {} at {},{},{} (nearest player {} blocks)",
                            p.key, p.x, p.y, p.z, (int) Math.sqrt(best));
                }
            }
          } catch (Throwable ex) {
            Eiv2Spawn.LOGGER.error("EIV2Spawn: point " + p.key + " tick error", ex);
          }
        }
    }

    private static void leashBack(SpawnConfig.Point p, Entity m) {
        m.setPosition(p.x, p.y, p.z);
        m.fallDistance = 0F;
        m.setVelocity(Vec3d.ZERO);
        if (m instanceof LivingEntity living) {
            var inst = living.getAttributeInstance(EntityAttributes.MAX_HEALTH);
            if (inst != null) living.setHealth((float) inst.getBaseValue());
        }
    }

    /** Спавн моба точки + инит датапака (тип/уровень/HP-счётчики/неймплейт/огонь). */
    public static boolean spawn(MinecraftServer server, ServerWorld world, SpawnConfig.Point p) {
        return spawnAt(server, world, p, 0, 0);
    }

    /** v85: спавн произвольной (скопированной) точки — набег на город. */
    public static boolean spawnCustom(MinecraftServer server, ServerWorld world, SpawnConfig.Point p) {
        return spawnAt(server, world, p, 0, 0);
    }

    /** v92: высота земли под точкой спавна — первый твёрдый блок сверху вниз от якоря точки.
     *  Листву пропускаем: мобы больше не появляются в воздухе и не стоят на деревьях. */
    private static int groundY(ServerWorld world, double x, double z, int anchorY) {
        int bx = (int) Math.floor(x);
        int bz = (int) Math.floor(z);
        int top = Math.min(world.getHeight() - 1, anchorY + 24);
        int bottom = Math.max(world.getBottomY(), anchorY - 32);
        for (int y = top; y >= bottom; y--) {
            BlockPos bp = new BlockPos(bx, y, bz);
            var state = world.getBlockState(bp);
            if (state.isAir()) continue;
            if (state.getBlock() instanceof LeavesBlock) continue;
            if (state.isSolidBlock(world, bp)) return y + 1;
        }
        return anchorY;
    }

    /** v104: сухая колонка в точке (ноги+голова без жидкости, под ногами твёрдое). */
    private static boolean isDryColumn(ServerWorld world, int bx, int feetY, int bz) {
        BlockPos feet = new BlockPos(bx, feetY, bz);
        BlockPos head = new BlockPos(bx, feetY + 1, bz);
        BlockPos below = new BlockPos(bx, feetY - 1, bz);
        if (!world.getBlockState(feet).getFluidState().isEmpty()) return false;
        if (!world.getBlockState(head).getFluidState().isEmpty()) return false;
        return world.getBlockState(below).isSolidBlock(world, below);
    }

    /** v104: точка спавна на сухой земле рядом с желаемой (спираль до 12 блоков). null — вокруг вода. */
    private static double[] findDrySpot(ServerWorld world, double x, double z, int anchorY) {
        int gy = groundY(world, x, z, anchorY);
        if (isDryColumn(world, (int) Math.floor(x), gy, (int) Math.floor(z))) return new double[]{x, gy, z};
        for (int r = 1; r <= 12; r++) {
            for (int dx = -r; dx <= r; dx++) {
                for (int dz = -r; dz <= r; dz++) {
                    if (Math.max(Math.abs(dx), Math.abs(dz)) != r) continue;
                    double cx = x + dx, cz = z + dz;
                    int gy2 = groundY(world, cx, cz, anchorY);
                    if (isDryColumn(world, (int) Math.floor(cx), gy2, (int) Math.floor(cz))) return new double[]{cx, gy2, cz};
                }
            }
        }
        return null;
    }

    /** v104: высота сухой земли для телепортов домой (CombatManager вода->дом). */
    public static int landY(ServerWorld world, double x, double z, int anchorY) {
        double[] s = findDrySpot(world, x, z, anchorY);
        return s != null ? (int) s[1] : groundY(world, x, z, anchorY);
    }

    private static boolean spawnAt(MinecraftServer server, ServerWorld world, SpawnConfig.Point p, double ox, double oz) {
      try {
        Identifier id = (p.mob == null) ? null : Identifier.tryParse(p.mob);
        if (id == null) return false;
        var type = Registries.ENTITY_TYPE.get(id);
        if (type == null) { Eiv2Spawn.LOGGER.warn("EIV2Spawn: unknown entity type " + p.mob); return false; }
        Entity e = type.create(world, SpawnReason.COMMAND);
        if (e == null) return false;
        // create(World,SpawnReason) - единственная валидная фабрика в Yarn 1.21.4;
        // персистентность (не деспавнится) ставим чтением NBT
        NbtCompound pnbt = new NbtCompound();
        pnbt.putBoolean("PersistenceRequired", true);
        e.readNbt(pnbt);

        double[] spot = findDrySpot(world, p.x + ox, p.z + oz, p.y); // v104: только сухая земля, в воде не спавним
        if (spot == null) return false; // вокруг точки одна вода — спавн отложится (очередь повторит через 5 c)
        e.setPosition(spot[0], spot[1], spot[2]); // v79: джиттер пачки по радиусу вокруг точки
        e.setSilent(true);
        e.addCommandTag("e2_mob");
        e.addCommandTag(p.elite ? "e2_elite" : "e2_white");
        e.addCommandTag("e2pt_" + p.key);
        e.addCommandTag("e2sp_" + p.key);
        if ("raid".equals(p.key)) e.addCommandTag("e2pt_raid"); // v85: набег
        e.addCommandTag("e2_tmp");
        e.addCommandTag("e2fall"); // датапак combat_leash не трогает падающих (снимает SpawnTicker)

        if (e instanceof LivingEntity living) {
            if (e instanceof SlimeEntity slime) slime.setSize(1, false); // v65: ДО атрибутов — setSize пересчитывал max_health в 1 (HP 22/1)
            setAttr(living, EntityAttributes.MAX_HEALTH, p.hp);
            setAttr(living, EntityAttributes.ATTACK_DAMAGE, CombatManager.mobDamage(p.pd, p.lvl)); // v104: ×1.5 + рост по уровню
            setAttr(living, EntityAttributes.ARMOR, p.arm);
            setAttr(living, EntityAttributes.KNOCKBACK_RESISTANCE, 1.0);
            setAttr(living, EntityAttributes.FOLLOW_RANGE, 32.0);
            setAttr(living, EntityAttributes.MOVEMENT_SPEED, p.spd);
            setAttr(living, EntityAttributes.SCALE, p.scale);
            living.setHealth((float) p.hp);
            // огненный резист сразу в Java, до спавна в мир: моб не успевает подгореть (утопленники днём)
            living.addStatusEffect(new StatusEffectInstance(StatusEffects.FIRE_RESISTANCE, StatusEffectInstance.INFINITE, 0, false, false));

            Text name = Text.literal("Lv" + p.lvl + " " + (p.elite ? "⭐ " : "") + p.name)
                    .formatted(p.elite ? Formatting.RED : Formatting.WHITE); // v65: элитки красные (датапак prep — тоже red)
            e.setCustomName(name);
            e.setCustomNameVisible(true);

            equip(living, EquipmentSlot.MAINHAND, p.hand);
            equip(living, EquipmentSlot.CHEST, p.chest);
            if (p.helmet != null && !p.helmet.isEmpty()) {
                equip(living, EquipmentSlot.HEAD, "minecraft:" + p.helmet + "_helmet");
            }
            // переутверждаем max HP после экипировки/сайза: страховка от пересчёта атрибута
            setAttr(living, EntityAttributes.MAX_HEALTH, p.hp);
            living.setHealth((float) p.hp);
            if (EventManager.bloodMoonActive()) { // v85: кровавая луна усиливает и свежих мобов
                setAttr(living, EntityAttributes.MAX_HEALTH, p.hp * 1.3);
                setAttr(living, EntityAttributes.ATTACK_DAMAGE, CombatManager.mobDamage(p.pd, p.lvl) * 1.4); // v104
                living.setHealth((float) (p.hp * 1.3));
            }
        }

        if (!world.spawnEntity(e)) return false;
        fallGuard.put(e.getUuid(), 80);
        TRACKED.add(e.getUuid());

        // инит датапака: скоры напрямую через API (селекторы @e[uuid=] молча не матчились -> npc_tick20 убивал мобов без e2_mlvl);
        // prep — по временному тегу e2init (спавн последовательный, гонок limit=1 нет)
        setScore(server, e, "e2_typeid", p.typeId);
        setScore(server, e, "e2_mlvl", p.lvl);
        setScore(server, e, "e2_hx", p.x * 10);
        setScore(server, e, "e2_hy", p.y * 10);
        setScore(server, e, "e2_hz", p.z * 10);
        if (e instanceof LivingEntity le2) CombatManager.updateNameplate(server, le2); // v74: неймплейт в моде (бывш. combat_nameplate_prep)
        setScore(server, e, "e2_lasthp", (int) Math.round(p.hp * 10));
        return true;
      } catch (Throwable ex) {
        Eiv2Spawn.LOGGER.error("EIV2Spawn: spawn failed for point " + (p == null ? "?" : p.key), ex);
        return false;
      }
    }

    /** Скор напрямую через API: холдер сущности — её UUID-строка (как у командных @s). */
    private static void setScore(MinecraftServer server, Entity e, String objective, int value) {
        try {
            var board = server.getScoreboard();
            var obj = board.getNullableObjective(objective);
            if (obj == null) return;
            var sc = board.getOrCreateScore(ScoreHolder.fromName(e.getUuidAsString()), obj, true);
            sc.setScore(value);
        } catch (Throwable ignored) {
        }
    }

    private static void setAttr(LivingEntity living, RegistryEntry<EntityAttribute> attr, double value) {
        var inst = living.getAttributeInstance(attr);
        if (inst != null) inst.setBaseValue(value);
    }

    private static void equip(LivingEntity living, EquipmentSlot slot, String itemId) {
        if (itemId == null || itemId.isEmpty()) return;
        Identifier id = Identifier.tryParse(itemId);
        if (id == null) return;
        var item = Registries.ITEM.get(id);
        if (item != null) living.equipStack(slot, new ItemStack(item));
    }

    private static void dispatch(MinecraftServer server, ServerWorld world, String command) {
        Eiv2Spawn.runSilent(server, command);
    }
}
