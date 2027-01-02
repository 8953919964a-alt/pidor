package eiv2.spawn;

import net.fabricmc.fabric.api.entity.event.v1.ServerLivingEntityEvents;
import net.minecraft.entity.Entity;
import net.minecraft.entity.EntityType;
import net.minecraft.entity.ItemEntity;
import net.minecraft.entity.LivingEntity;
import net.minecraft.entity.mob.MobEntity;
import net.minecraft.entity.SpawnReason;
import net.minecraft.entity.attribute.EntityAttribute;
import net.minecraft.entity.attribute.EntityAttributeModifier;
import net.minecraft.entity.attribute.EntityAttributes;
import net.minecraft.entity.damage.DamageSource;
import net.minecraft.entity.damage.DamageType;
import net.minecraft.entity.damage.DamageTypes;
import net.minecraft.entity.decoration.DisplayEntity;
import net.minecraft.entity.effect.StatusEffectInstance;
import net.minecraft.entity.effect.StatusEffects;
import net.minecraft.entity.DamageUtil;
import net.minecraft.nbt.NbtCompound;
import net.minecraft.particle.ParticleTypes;
import net.minecraft.registry.Registries;
import net.minecraft.registry.RegistryKey;
import net.minecraft.registry.RegistryKeys;
import net.minecraft.registry.entry.RegistryEntry;
import net.minecraft.registry.tag.TagKey;
import net.minecraft.scoreboard.ScoreHolder;
import net.minecraft.server.MinecraftServer;
import net.minecraft.server.network.ServerPlayerEntity;
import net.minecraft.server.world.ServerWorld;
import net.minecraft.text.Text;
import net.minecraft.util.Formatting;
import net.minecraft.util.Identifier;
import net.minecraft.util.math.Vec3d;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Random;
import java.util.Set;
import java.util.UUID;

/**
 * v74 (этап 3 миграции): бой в моде вместо датапака (бывш. combat/*).
 * Семантика 1-в-1 с datapack combat_hit/death/heal/nameplate/leash:
 * мили-удар игрока по e2_mob — урон режется под e2_wdp+e2_wdm (PlayerStats),
 * крит +15% (бросок по e2_wcrit), тегхит +50% (e2_wtag), вампиризм в e2_pend
 * (применение — healApply ниже), анти-свип по тику, Капитан (typeid 10) зовёт
 * утопленников на первом ударе, попапы-цифры, награды за убийство (половина
 *xp/монет соседям в радиусе 32, прогресс квеста убийце), вакуум лута,
 * неймплейты Lv/❤hp, поводок в пустоту без игроков рядом, резист к e2:magic.
 * Боссы (typeid 21..25) награды не получают здесь — ими рулит BossManager.
 */
public class CombatManager {
    // награды по e2_typeid: 1..6 белые, 7..11 элитки, 12..17 белые границы, 21..30 боссы (BossManager), 31..35 элитки границы (v75)
    private static final int[] XP = {0, 4, 6, 6, 9, 10, 12, 15, 17, 24, 31, 41,
            24, 23, 28, 31, 34, 36, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 86, 81, 105, 111, 155};
    private static final int[] MON = {0, 5, 7, 5, 3, 7, 9, 20, 22, 28, 34, 45,
            16, 14, 20, 22, 18, 26, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 95, 88, 120, 125, 170};

    private static final String[] NAMES = new String[36];
    private static final Formatting[] NAME_COLORS = new Formatting[36];

    static {
        NAMES[1] = "Прибрежный вор";
        NAMES[2] = "Топляк-грузчик";
        NAMES[3] = "Тростниковая тварь";
        NAMES[4] = "Озёрный слизень";
        NAMES[5] = "Дикий вепрь";
        NAMES[6] = "Утопленник-рыбак";
        NAMES[7] = "Портовый надзиратель";
        NAMES[8] = "Страж маяка";
        NAMES[9] = "Тень под пирсом";
        NAMES[10] = "Капитан утопленников";
        NAMES[11] = "Левиафан-молодняк";
        NAMES[21] = "Хранитель Маяка";
        NAMES[22] = "Страж Карьера";
        NAMES[23] = "Громила Залива";
        NAMES[24] = "Хозяйка Глубин";
        NAMES[25] = "Архаэль, Утопший Бог";
        NAMES[12] = "Шипастый вепрь";
        NAMES[13] = "Дорожный паук";
        NAMES[14] = "Костяной страж";
        NAMES[15] = "Мёрзлый скелет";
        NAMES[16] = "Магмовый слизень";
        NAMES[17] = "Болотный мертвец";
        NAMES[26] = "Владыка Штормов";
        NAMES[27] = "Морозный колосс";
        NAMES[28] = "Матерь Панцирей";
        NAMES[29] = "Повелитель Ночи";
        NAMES[30] = "Сердце Бездны";
        NAMES[31] = "Вождь Стада";
        NAMES[32] = "Мёрзлый жрец";
        NAMES[33] = "Матерь Топи";
        NAMES[34] = "Теневой палач";
        NAMES[35] = "Страж Бездны";
        for (int i = 1; i <= 6; i++) NAME_COLORS[i] = Formatting.WHITE;
        for (int i = 7; i <= 11; i++) NAME_COLORS[i] = Formatting.RED;
        for (int i = 12; i <= 17; i++) NAME_COLORS[i] = Formatting.WHITE;
        for (int i = 21; i <= 24; i++) NAME_COLORS[i] = Formatting.DARK_RED;
        NAME_COLORS[25] = Formatting.GOLD;
        for (int i = 26; i <= 29; i++) NAME_COLORS[i] = Formatting.DARK_RED;
        NAME_COLORS[30] = Formatting.GOLD;
        for (int i = 31; i <= 35; i++) NAME_COLORS[i] = Formatting.RED;
    }

    // v111: сигнатурный (фирменный) бонус-дроп каждого вида — таблицы лута у всех были шаблонными.
    // Выдаётся убийце напрямую поверх лут-таблицы и тематической брони (rollArmorDrop).
    private static final String[] SIG_ITEM = new String[36];
    private static final double[] SIG_CHANCE = new double[36];
    static {
        Object[][] sig = {
            {1, "candle", 0.10}, {2, "bread2", 0.10}, {3, "potion_hp", 0.04}, {4, "shard", 0.04},
            {5, "hide", 0.15}, {6, "pearl", 0.08}, {7, "alloy", 0.08}, {8, "living_gold", 0.05},
            {9, "ember", 0.10}, {10, "sword_t2m", 0.03}, {11, "essence_fallen", 0.03}, {12, "pork", 0.20},
            {13, "fiber", 0.20}, {14, "boots_t3", 0.02}, {15, "ice_crystal", 0.10}, {16, "alloy", 0.12},
            {17, "potion_hp", 0.08}, {31, "hide", 0.25}, {32, "ice_crystal", 0.18}, {33, "shard", 0.20},
            {34, "pearl", 0.20}, {35, "essence_fallen", 0.05},
        };
        for (Object[] row : sig) {
            int tid = (Integer) row[0];
            SIG_ITEM[tid] = (String) row[1];
            SIG_CHANCE[tid] = (Double) row[2];
        }
    }

    private static void rollSignatureDrop(MinecraftServer server, ServerPlayerEntity killer, int typeId) {
        if (typeId < 0 || typeId >= SIG_ITEM.length || SIG_ITEM[typeId] == null) return;
        if (RAND.nextDouble() >= SIG_CHANCE[typeId]) return;
        String snbt = ItemData.SNBT.get(SIG_ITEM[typeId]);
        if (snbt != null) Eiv2Spawn.runSilent(server, "give " + killer.getName().getString() + " " + snbt + " 1");
    }

    private static final Identifier MELEE_ID = Identifier.of("eiv2spawn", "melee");
    private static final RegistryKey<DamageType> MELEE_KEY = RegistryKey.of(RegistryKeys.DAMAGE_TYPE, MELEE_ID);
    private static final Identifier HEAL_ID = Identifier.of("e2", "heal");
    private static final TagKey<DamageType> MAGIC_TAG = TagKey.of(RegistryKeys.DAMAGE_TYPE, Identifier.of("eiv2", "magic_dmg"));

    private static final Random RAND = new Random();
    private static int tick = 0;
    /** Анти-свип: игрок -> тик последнего обработанного удара. */
    private static final Map<UUID, Long> LAST_SWING = new HashMap<>();
    /** Капитаны, уже призвавшие утопленников. */
    private static final Set<UUID> CAPTAINS = new HashSet<>();

    private static class HitRec {
        long tick;
        float amt;
    }
    /** Зеркало ванильного гейта неуязвимости (hurtTime): моб -> (тик, урон). */
    private static final Map<UUID, HitRec> LAST_HIT = new HashMap<>();

    private static class Popup {
        final UUID id;
        int steps;
        Popup(UUID id) { this.id = id; }
    }
    private static final List<Popup> POPUPS = new ArrayList<>();
    /** Вакуум лута: игрок -> тик срабатывания (через 2 тика после смерти моба). */
    private static final Map<UUID, Long> VACUUM = new HashMap<>();

    // v100: запись типа урона eiv2spawn:melee НЕ кэшируем в static. Раньше кэшировалась раз и навсегда:
    // при перезаходе в мир (новый интегрированный сервер в том же JVM) запись принадлежала старому реестру,
    // сервер не мог закодировать пакет damage_event -> EncoderException и дисконнект при первом ударе.

    public static void reset() {
        tick = 0;
        LAST_SWING.clear();
        CAPTAINS.clear();
        LAST_HIT.clear();
        POPUPS.clear();
        VACUUM.clear();
    }

    /** Регистрация событий боя (вызывается из Eiv2Spawn). */
    public static void register() {
        ServerLivingEntityEvents.ALLOW_DAMAGE.register(CombatManager::allowDamage);
        ServerLivingEntityEvents.AFTER_DAMAGE.register(CombatManager::afterDamage);
        ServerLivingEntityEvents.AFTER_DEATH.register(CombatManager::afterDeath);
    }

    // ---------- скорборды ----------

    private static int getEntityScore(MinecraftServer server, Entity e, String objective) {
        try {
            var board = server.getScoreboard();
            var obj = board.getNullableObjective(objective);
            if (obj == null) return 0;
            var s = board.getScore(ScoreHolder.fromName(e.getUuidAsString()), obj);
            return s == null ? 0 : s.getScore();
        } catch (Throwable ignored) {
            return 0;
        }
    }

    private static void setEntityScore(MinecraftServer server, Entity e, String objective, int value) {
        try {
            var board = server.getScoreboard();
            var obj = board.getNullableObjective(objective);
            if (obj == null) return;
            board.getOrCreateScore(ScoreHolder.fromName(e.getUuidAsString()), obj, true).setScore(value);
        } catch (Throwable ignored) {
        }
    }

    private static void addPlayerScore(MinecraftServer server, ServerPlayerEntity p, String objective, int delta) {
        PlayerStats.setScore(server, p, objective, PlayerStats.getScore(server, p, objective) + delta);
    }

    // ---------- мили-удар (бывш. combat_hit) ----------

    private static boolean allowDamage(LivingEntity entity, DamageSource source, float amount) {
        try {
            if (source.isOf(MELEE_KEY)) return true; // наш собственный урон — не трогаем
            if (!entity.getCommandTags().contains("e2_mob")) return true;
            if (!(source.getAttacker() instanceof ServerPlayerEntity player)) return true;
            if (!source.isOf(DamageTypes.PLAYER_ATTACK)) return true; // стрелы и прочее — ванильно
            MinecraftServer server = entity.getServer();
            if (server == null) return true;
            ServerWorld world = (ServerWorld) entity.getWorld();
            long now = world.getTime();

            int typeId = getEntityScore(server, entity, "e2_typeid");
            int mlvl = getEntityScore(server, entity, "e2_mlvl");
            // как в датапаке: цели игрока пишутся даже на свипе
            PlayerStats.setScore(server, player, "e2_mlvl", mlvl);
            PlayerStats.setScore(server, player, "e2_mtype", typeId);

            // анти-свип: второй удар в тот же тик не наносит урона
            Long lastSwing = LAST_SWING.get(player.getUuid());
            if (lastSwing != null && lastSwing == now) return false;
            LAST_SWING.put(player.getUuid(), now);
            if (LAST_SWING.size() > 1000) LAST_SWING.clear();

            int wdp = PlayerStats.getScore(server, player, "e2_wdp");
            int wdm = PlayerStats.getScore(server, player, "e2_wdm");
            int expd10 = wdp + wdm;
            if (expd10 <= 0) return true; // голые руки / чужое оружие — ванильный урон

            if (entity.getCommandTags().contains("e2_boss")) addPlayerScore(server, player, "e2_bossdmg", expd10);

            DamageSource src = entity.getDamageSources().playerAttack(player);
            float armor = entity.getArmor();
            float tough = (float) entity.getAttributeValue(EntityAttributes.ARMOR_TOUGHNESS);
            float baseAfter = DamageUtil.getDamageLeft(entity, amount, src, armor, tough);
            float total = Math.min(baseAfter, expd10 / 10f);

            int wcrit = PlayerStats.getScore(server, player, "e2_wcrit");
            int wvamp = PlayerStats.getScore(server, player, "e2_wvamp");
            int wtag = PlayerStats.getScore(server, player, "e2_wtag");

            int critBonus10 = 0;
            boolean crit = RAND.nextInt(100) + 1 <= wcrit;
            if (crit) {
                critBonus10 = expd10; // v92: крит = +100% к урону (4.5 -> 9), а не +15%
                total += DamageUtil.getDamageLeft(entity, critBonus10 / 10f, src, armor, tough);
                world.spawnParticles(ParticleTypes.CRIT, entity.getX(), entity.getY() + 1, entity.getZ(), 8, 0.4, 0.4, 0.4, 0.1);
            }
            if (wtag >= 1 && RAND.nextInt(100) + 1 <= wtag) {
                int tagBonus10 = expd10 / 2;
                total += DamageUtil.getDamageLeft(entity, tagBonus10 / 10f, src, armor, tough);
            }

            // v106: вамп и попап — СТРОГО от фактически снятого HP моба (замер ниже, после применения).
            // v104 считал effective (расчётный урон до ванильного hurtTime-гейта): перебив давал вамп от
            // полного удара, а клики в окне hurtTime — от «лишнего» расчёта. Замер delta-HP честнее любого гейта:
            // заблокированный клик = 0 HP ушло = 0 хила; перебив = только оставшееся HP.
            float hpBefore = entity.getHealth();

            // v106: сам вамп-начисление перенесено под применение урона (см. actualDealt ниже)

            // Капитан (typeid 10) на первом ударе зовёт утопленников
            if (typeId == 10 && CAPTAINS.add(entity.getUuid())) {
                summonCaptainAdds(server, world, entity);
            }

            // применяем посчитанный урон своим типом (броня уже учтена по частям)
            if (total > 0) {
                RegistryEntry.Reference<DamageType> bypass = null; // v100: свежая запись из ТЕКУЩЕГО реестра мира, без static-кэша
                try { bypass = world.getRegistryManager().getOrThrow(RegistryKeys.DAMAGE_TYPE).getEntry(MELEE_ID).orElse(null); } catch (Throwable ignored) { }
                if (bypass != null) {
                    entity.sidedDamage(new DamageSource(bypass, player, player), total);
                } else {
                    entity.sidedDamage(src, total);
                }
            }
            // v106: фактически нанесённый урон = сколько HP реально ушло у моба (0 — заблокирован hurtTime/перебив не в счёт)
            float actualDealt = Math.max(0f, hpBefore - entity.getHealth());
            if (actualDealt > 0) {
                if (wvamp >= 1 && player.getHealth() < player.getMaxHealth()) {
                    int heal = Math.round(actualDealt * wvamp); // сотые HP: actualDealt * wvamp%
                    if (heal >= 1) {
                        int pendNow = PlayerStats.getScore(server, player, "e2_pend");
                        PlayerStats.setScore(server, player, "e2_pend", Math.min(pendNow + heal, 300)); // банк обрезан, на полном HP не копится
                        PlayerStats.setScore(server, player, "e2_vflag", 1);
                    }
                }
                int shownDamage = Math.max(1, Math.round(actualDealt));
                spawnPopup(world, entity, "-" + shownDamage, crit ? Formatting.GOLD : Formatting.WHITE);
            }
            return false; // ванильный удар отменяем — урон уже применён
        } catch (Throwable ex) {
            Eiv2Spawn.LOGGER.error("EIV2Spawn: combat allowDamage error", ex);
            return true;
        }
    }

    private static void summonCaptainAdds(MinecraftServer server, ServerWorld world, LivingEntity captain) {
        try {
            Eiv2Spawn.runSilent(server, "execute positioned " + fmt(captain.getX()) + " " + fmt(captain.getY()) + " " + fmt(captain.getZ())
                    + " run tellraw @a[distance=..20] [{\"text\":\"Капитан зовёт утопленников!\",\"color\":\"red\"}]");
            for (int i = 0; i < 2; i++) {
                Entity created = EntityType.DROWNED.create(world, SpawnReason.COMMAND);
                if (!(created instanceof LivingEntity le)) continue;
                NbtCompound pnbt = new NbtCompound();
                pnbt.putBoolean("PersistenceRequired", true);
                le.readNbt(pnbt);
                le.setPosition(captain.getX(), captain.getY(), captain.getZ());
                le.setSilent(true);
                le.addCommandTag("e2_mob");
                setAttr(le, EntityAttributes.MAX_HEALTH, 22);
                setAttr(le, EntityAttributes.ATTACK_DAMAGE, mobDamage(5, 4)); // v111: белый ур.4
                setAttr(le, EntityAttributes.ARMOR, 1);
                setAttr(le, EntityAttributes.KNOCKBACK_RESISTANCE, 1.0);
                setAttr(le, EntityAttributes.FOLLOW_RANGE, 32.0);
                setAttr(le, EntityAttributes.MOVEMENT_SPEED, 0.26);
                setAttr(le, EntityAttributes.SCALE, 1.0);
                le.setHealth(22f);
                le.addStatusEffect(new StatusEffectInstance(StatusEffects.FIRE_RESISTANCE, StatusEffectInstance.INFINITE, 0, false, false));
                if (!world.spawnEntity(le)) continue;
                setEntityScore(server, le, "e2_typeid", 6);
                setEntityScore(server, le, "e2_mlvl", 4);
                setEntityScore(server, le, "e2_hx", (int) Math.round(le.getX() * 10));
                setEntityScore(server, le, "e2_hy", (int) Math.round(le.getY() * 10));
                setEntityScore(server, le, "e2_hz", (int) Math.round(le.getZ() * 10));
                updateNameplate(server, le);
            }
        } catch (Throwable ex) {
            Eiv2Spawn.LOGGER.error("EIV2Spawn: captain summon failed", ex);
        }
    }

    // ---------- резист к e2:magic (бывш. combat_player_hurt_magic) ----------

    private static void afterDamage(LivingEntity entity, DamageSource source, float baseTaken, float taken, boolean blocked) {
        try {
            if (!(entity instanceof ServerPlayerEntity p)) return;
            // v91: диагностика — сколько урона реально проходит по игроку (видно в логе)
            if (taken > 0.0F) {
                Eiv2Spawn.LOGGER.info("EIV2Spawn: player {} took {} damage, hp now {}/{}",
                        p.getName().getString(), taken, p.getHealth(), p.getMaxHealth());
            }
            if (!source.isIn(MAGIC_TAG)) return;
            MinecraftServer server = p.getServer();
            if (server == null) return;
            int taken10 = Math.round(taken * 10f);
            if (taken10 <= 0) return;
            int lvl = PlayerStats.getScore(server, p, "e2_lvl");
            int cap = lvl * 10;
            if (cap == 0) cap = 10;
            int red = PlayerStats.getScore(server, p, "e2_marm") * 75 / cap;
            if (red > 75) red = 75;
            int res10 = PlayerStats.getScore(server, p, "e2_gres") * 10;
            int taken2 = Math.max(0, taken10 - res10);
            int heal = (taken10 - taken2) + taken2 * red / 100;
            float nh = Math.min(p.getHealth() + heal / 10f, p.getMaxHealth());
            p.setHealth(nh);
            PlayerStats.setScore(server, p, "e2_ph", Math.round(nh * 10f));
        } catch (Throwable ex) {
            Eiv2Spawn.LOGGER.error("EIV2Spawn: magic resist error", ex);
        }
    }

    // ---------- смерть и награды (бывш. combat_death) ----------

    private static void afterDeath(LivingEntity entity, DamageSource source) {
        try {
            if (!entity.getCommandTags().contains("e2_mob")) return;
            MinecraftServer server = entity.getServer();
            if (server == null) return;
            ServerWorld world = (ServerWorld) entity.getWorld();
            int typeId = getEntityScore(server, entity, "e2_typeid");
            LAST_HIT.remove(entity.getUuid());
            if (typeId >= 21 && typeId <= 30) return; // боссы — BossManager
            if ((typeId < 1 || typeId > 17) && (typeId < 31 || typeId > 35)) return;
            if (!(source.getAttacker() instanceof ServerPlayerEntity killer)) return;
            // v85: статистика убийств (бестиарий) + прогресс дейлика Млады
            try {
                addPlayerScore(server, killer, "e2_k" + typeId, 1);
                int daily = PlayerStats.getScore(server, killer, "e2_daily");
                boolean eliteTag = entity.getCommandTags().contains("e2_elite");
                if (daily == 1 && !eliteTag) {
                    int dp2 = PlayerStats.getScore(server, killer, "e2_dprog");
                    if (dp2 < 12) PlayerStats.setScore(server, killer, "e2_dprog", dp2 + 1);
                } else if (daily == 3 && eliteTag) {
                    int dp2 = PlayerStats.getScore(server, killer, "e2_dprog");
                    if (dp2 < 2) PlayerStats.setScore(server, killer, "e2_dprog", dp2 + 1);
                }
            } catch (Throwable ignored) { }
            int xp = XP[typeId];
            int mon = MON[typeId];
            if (EventManager.bloodMoonActive()) { xp *= 2; mon *= 2; } // v85: кровавая луна — награды x2
            addPlayerScore(server, killer, "e2_xp", xp);
            addPlayerScore(server, killer, "e2_money", mon);
            // половина — игрокам в радиусе 32 (до 10 ближайших, кроме убийцы)
            if (xp >= 1) {
                double ex = entity.getX(), ey = entity.getY(), ez = entity.getZ();
                List<ServerPlayerEntity> near = new ArrayList<>();
                for (ServerPlayerEntity p : world.getPlayers(pl -> true)) {
                    if (p == killer) continue;
                    double dx = p.getX() - ex, dy = p.getY() - ey, dz = p.getZ() - ez;
                    if (dx * dx + dy * dy + dz * dz <= 32.0 * 32.0) near.add(p);
                }
                near.sort((a, b) -> Double.compare(a.squaredDistanceTo(entity), b.squaredDistanceTo(entity)));
                for (int i = 0; i < Math.min(10, near.size()); i++) {
                    addPlayerScore(server, near.get(i), "e2_xp", xp / 2);
                    addPlayerScore(server, near.get(i), "e2_money", mon / 2);
                }
            }
            // прогресс квеста убийцы
            int qstage = PlayerStats.getScore(server, killer, "e2_qstage");
            if ((qstage == 1 && typeId >= 1 && typeId <= 6)
                    || (qstage == 3 && typeId >= 7 && typeId <= 8)
                    || (qstage == 9 && ((typeId >= 1 && typeId <= 6) || (typeId >= 12 && typeId <= 17)))
                    || (qstage == 10 && typeId >= 31 && typeId <= 35)) {
                QuestProgress.credit(server, killer); // v77: прогресс квеста в Java
            }
            // v85: кровавая луна — бонусный дроп звёзд
            if (EventManager.bloodMoonActive()) {
                try {
                    String snbt = null;
                    if (RAND.nextInt(100) < 35) snbt = ItemData.SNBT.get("star_s");
                    if (snbt == null && entity.getCommandTags().contains("e2_elite") && RAND.nextInt(100) < 20) snbt = ItemData.SNBT.get("star_b");
                    if (snbt != null) Eiv2Spawn.runSilent(server, "give " + killer.getName().getString() + " " + snbt + " 1");
                } catch (Throwable ignored) { }
            }
            try { rollArmorDrop(server, killer, entity, typeId); } catch (Throwable ignored) { } // v104: тематическая броня
            try { rollSignatureDrop(server, killer, typeId); } catch (Throwable ignored) { } // v111: фирменный дроп вида
            scheduleVacuum(killer);
            setEntityScore(server, entity, "e2_mtype", 0);
        } catch (Throwable ex) {
            Eiv2Spawn.LOGGER.error("EIV2Spawn: combat afterDeath error", ex);
        }
    }

    /** Вакуум лута убийце через 2 тика (бывш. combat_vacuum). */
    public static void scheduleVacuum(ServerPlayerEntity p) {
        VACUUM.put(p.getUuid(), (long) tick + 2);
    }

    // ---------- вамп-хил (бывш. combat_heal_apply/heal_done/healmod + player_tick тайминги) ----------

    private static void healTick(MinecraftServer server, ServerPlayerEntity p) {
        int pend = PlayerStats.getScore(server, p, "e2_pend");
        if (pend > 300) { // v93: обрезанный банк (старый неограниченный мог лежать в скорборде и выхиливать разом)
            pend = 300;
            PlayerStats.setScore(server, p, "e2_pend", pend);
        }
        if (pend >= 100) healApply(server, p, pend);
    }

    private static void healApply(MinecraftServer server, ServerPlayerEntity p, int pend) {
        ServerWorld world = p.getServerWorld();
        int ph = (int) (p.getHealth() * 10f);
        PlayerStats.setScore(server, p, "e2_ph", ph);
        if (ph <= 0) {
            PlayerStats.setScore(server, p, "e2_vflag", 0);
            PlayerStats.setScore(server, p, "e2_pend", 0);
            return;
        }
        int max10 = (int) (p.getMaxHealth() * 10f);
        if (ph >= max10) {
            PlayerStats.setScore(server, p, "e2_vflag", 0);
            PlayerStats.setScore(server, p, "e2_pend", 0);
            return;
        }
        int add = pend / 10;
        int applied10 = Math.min(add, max10 - ph);
        p.heal(applied10 / 10.0f); // v93: прямой хил ровно на накопленное — без трюка с временным занижением макс. HP + Instant Health amp5 (он и давал скачки в фулл-HP)
        PlayerStats.setScore(server, p, "e2_pend", pend - add * 10);
        PlayerStats.setScore(server, p, "e2_hst", 0);
        int appl = applied10;
        if (PlayerStats.getScore(server, p, "e2_vflag") == 1 && appl >= 1) {
            PlayerStats.setScore(server, p, "e2_heal100", appl * 10);
            PlayerStats.setScore(server, p, "e2_hflash", 3);
            world.spawnParticles(ParticleTypes.HEART, p.getX(), p.getY() + 1.9, p.getZ(), 1, 0.3, 0.2, 0.3, 0.0);
        }
        PlayerStats.setScore(server, p, "e2_vflag", 0);
    }

    // ---------- попапы (бывш. combat_popup + pop_float) ----------

    private static void spawnPopup(ServerWorld world, LivingEntity mob, String text, Formatting color) {
        try {
            var td = EntityType.TEXT_DISPLAY.create(world, SpawnReason.COMMAND);
            if (td == null) return;
            double off = (RAND.nextInt(11) - 5) / 10.0;
            td.setPosition(mob.getX() + off, mob.getY() + 1.7, mob.getZ());
            td.setSilent(true);
            td.addCommandTag("e2_pop"); // как в датапаке (диагностика считает попапы по тегу)
            td.setBillboardMode(DisplayEntity.BillboardMode.CENTER);
            td.setBackground(0);
            td.setDisplayFlags((byte) 0x03); // SHADOW_FLAG | SEE_THROUGH_FLAG (как NBT shadow:1b,see_through:1b)
            td.setText(Text.literal(text).formatted(color, Formatting.BOLD));
            if (world.spawnEntity(td)) POPUPS.add(new Popup(td.getUuid()));
        } catch (Throwable ex) {
            Eiv2Spawn.LOGGER.error("EIV2Spawn: popup spawn failed", ex);
        }
    }

    private static void tickPopups(ServerWorld world) {
        var it = POPUPS.iterator();
        while (it.hasNext()) {
            Popup pop = it.next();
            Entity e = world.getEntity(pop.id);
            if (e == null || e.isRemoved()) {
                it.remove();
                continue;
            }
            e.setPosition(e.getX(), e.getY() + 0.12, e.getZ());
            pop.steps++;
            if (pop.steps >= 2) { // v92: цифра исчезает почти сразу (~0.5 c), а не висит 3.5 c
                e.discard();
                it.remove();
            }
        }
    }

    // ---------- неймплейты (бывш. combat_nameplate_prep), скан раз в секунду ----------

    /** Имя Lv/❤hp обновляется только при смене HP (как prep по e2_lasthp). */
    public static void updateNameplate(MinecraftServer server, LivingEntity le) {
        int hp10 = (int) (le.getHealth() * 10f);
        int lasthp = getEntityScore(server, le, "e2_lasthp");
        boolean nameMissing = le.getCustomName() == null || !le.isCustomNameVisible(); // v104: у части элиток HP не видно — имя потеряно, а кэш lasthp не даёт перерисовать
        if (hp10 == lasthp && !nameMissing) return;
        setEntityScore(server, le, "e2_lasthp", hp10);
        int typeId = getEntityScore(server, le, "e2_typeid");
        if (typeId < 0 || typeId >= NAMES.length || NAMES[typeId] == null) return;
        // v110: боссам (21..30) HP-неймплейт над головой ВКЛЮЧЁН снова (попросил игрок: на боссе не видно HP) + боссбар сверху
        int lvl = getEntityScore(server, le, "e2_mlvl");
        int hp = (int) le.getHealth();
        int max = (int) le.getMaxHealth();
        Text name = Text.literal("Lv" + lvl + " ")
                .append(Text.literal(NAMES[typeId]).formatted(NAME_COLORS[typeId]))
                .append(Text.literal(" ❤" + hp + "/" + max).formatted(Formatting.RED));
        le.setCustomName(name);
        le.setCustomNameVisible(true);
    }

    private static void scanMobs(MinecraftServer server, ServerWorld world) {
        List<Entity> toDiscard = new ArrayList<>();
        for (Entity e : world.iterateEntities()) {
            if (!(e instanceof LivingEntity le)) continue;
            var tags = e.getCommandTags();
            if (!tags.contains("e2_mob")) continue;
            int mlvl = getEntityScore(server, e, "e2_mlvl");
            if (mlvl < 1) { // как npc_tick20: мобы без уровня умирают
                toDiscard.add(e);
                continue;
            }
            updateNameplate(server, le);
            if (!le.hasStatusEffect(StatusEffects.FIRE_RESISTANCE)) {
                le.addStatusEffect(new StatusEffectInstance(StatusEffects.FIRE_RESISTANCE, 600, 0, true, false));
            }
            // v104: мобы не живут в воде — оказался в воде, возвращаемся домой на сухую землю точки
            if (!tags.contains("e2_boss") && e.isTouchingWater()) {
                String ptKeyW = null;
                for (String t : tags) if (t.startsWith("e2pt_")) { ptKeyW = t.substring(5); break; }
                if (ptKeyW != null) {
                    SpawnConfig.Point homeW = SpawnConfig.byKey(ptKeyW);
                    if (homeW != null) {
                        int gyW = SpawnTicker.landY(world, homeW.x, homeW.z, homeW.y);
                        e.setPosition(homeW.x, gyW, homeW.z);
                        e.setVelocity(Vec3d.ZERO);
                        if (e instanceof MobEntity meW) meW.setTarget(null);
                    }
                }
            }
            // v102: поводок ДОМОЙ — моб дальше 24 блоков от своей точки возвращается на точку.
            // Иначе пачки гнались за игроком прямо в город (топляки в городских улицах, latest-11).
            if (!tags.contains("e2_boss") && !tags.contains("e2fall")) {
                String ptKey = null;
                for (String t : tags) if (t.startsWith("e2pt_")) { ptKey = t.substring(5); break; }
                if (ptKey != null) {
                    SpawnConfig.Point home = SpawnConfig.byKey(ptKey);
                    if (home != null) {
                        double dx = e.getX() - home.x, dz = e.getZ() - home.z;
                        if (dx * dx + dz * dz > 24.0 * 24.0) {
                            e.setPosition(home.x, home.y + 1, home.z);
                            e.setVelocity(Vec3d.ZERO);
                            if (e instanceof MobEntity me) me.setTarget(null);
                        }
                    }
                }
            }
            // v102: пауки агрессивны и ДНЁМ (ванильные пауки днём нейтральны — жалоба игрока): выживание в 24 блоках — цель
            if (e.getType() == EntityType.SPIDER || e.getType() == EntityType.CAVE_SPIDER) {
                ServerPlayerEntity prey = null;
                double bestD = 24.0 * 24.0;
                for (ServerPlayerEntity p : server.getPlayerManager().getPlayerList()) {
                    if (!p.isAlive() || p.isSpectator() || p.isCreative()) continue;
                    double d2 = p.squaredDistanceTo(e);
                    if (d2 < bestD) { bestD = d2; prey = p; }
                }
                if (prey != null && e instanceof MobEntity me && me.getTarget() != prey) me.setTarget(prey);
            }
            // поводок: никого в радиусе 32 — в пустоту (бывш. combat_leash)
            if (!tags.contains("e2_boss") && !tags.contains("e2fall")) {
                boolean near = false;
                for (ServerPlayerEntity p : server.getPlayerManager().getPlayerList()) {
                    if (p.squaredDistanceTo(e) <= 32.0 * 32.0) { near = true; break; }
                }
                if (!near) e.setPosition(e.getX(), -300, e.getZ());
            }
        }
        for (Entity e : toDiscard) e.discard();
    }

    // ---------- тик ----------

    public static void onServerTick(MinecraftServer server) {
        ServerWorld world = server.getOverworld();
        if (world == null) return;
        tick++;
        // v108: каждые 2 минуты — уборка предметов с земли + сообщение в чат
        if (server.getTicks() > 0 && server.getTicks() % 2400 == 0) {
            try {
                int removed = 0;
                for (Entity e : world.iterateEntities()) {
                    if (e instanceof ItemEntity) { e.discard(); removed++; }
                }
                if (removed > 0) {
                    Text msg = Text.literal("Предметы на земле убраны: " + removed).formatted(Formatting.GOLD);
                    for (ServerPlayerEntity pl : server.getPlayerManager().getPlayerList()) pl.sendMessage(msg, false);
                    Eiv2Spawn.LOGGER.info("EIV2Spawn: ground drop cleanup removed {} items", removed);
                }
            } catch (Throwable ex) {
                Eiv2Spawn.LOGGER.error("EIV2Spawn: ground drop cleanup error", ex);
            }
        }
        try {
            for (ServerPlayerEntity p : server.getPlayerManager().getPlayerList()) {
                if (p.isAlive()) healTick(server, p);
            }
        } catch (Throwable ex) {
            Eiv2Spawn.LOGGER.error("EIV2Spawn: combat heal tick error", ex);
        }
        if (tick % 5 == 0) {
            try {
                tickPopups(world);
            } catch (Throwable ex) {
                Eiv2Spawn.LOGGER.error("EIV2Spawn: popups tick error", ex);
            }
        }
        if (!VACUUM.isEmpty()) {
            try {
                var it = VACUUM.entrySet().iterator();
                while (it.hasNext()) {
                    var en = it.next();
                    if (tick < en.getValue()) continue;
                    it.remove();
                    ServerPlayerEntity p = server.getPlayerManager().getPlayer(en.getKey());
                    if (p == null || !p.isAlive()) continue;
                    for (Entity e : world.iterateEntities()) {
                        if (e instanceof ItemEntity && e.squaredDistanceTo(p) <= 36.0) {
                            e.setPosition(p.getX(), p.getY() + 1, p.getZ());
                        }
                    }
                }
            } catch (Throwable ex) {
                Eiv2Spawn.LOGGER.error("EIV2Spawn: vacuum error", ex);
            }
        }
        if (tick % 20 == 0) {
            try {
                scanMobs(server, world);
            } catch (Throwable ex) {
                Eiv2Spawn.LOGGER.error("EIV2Spawn: combat scan error", ex);
            }
        }
    }

    /** v104: урон мобов по игроку. База точек/боссов ×1.5, и +6% за каждый уровень выше 1
     *  (ур.1 ≈×1.5, ур.5 ≈×1.9, ур.9 ≈×2.2 от базовой pd). Применяется в SpawnTicker/BossManager при спавне. */
    public static double mobDamage(double basePd, int lvl) {
        int l = Math.max(1, lvl);
        return basePd * 1.5 * (1.0 + (l - 1) * 0.06);
    }

    // v104: бонусный дроп брони по темам мобов (поверх лут-таблиц, где у всех белых падает только t1).
    // Физ. сеты — Морской (t2p), маг. — Глубин (t2m); элитки и поздние белые дают также Шторм (t3).
    private static final String[] ARMOR_T2P = {"helm_t2p", "chest_t2p", "legs_t2p", "boots_t2p"};
    private static final String[] ARMOR_T2M = {"helm_t2m", "chest_t2m", "legs_t2m", "boots_t2m"};
    private static final String[] ARMOR_T3 = {"helm_t3", "chest_t3", "legs_t3", "boots_t3"};

    private static String[] thematicT2(String mobPath) {
        return switch (mobPath) {
            case "illusioner", "evoker", "bogged", "stray", "spider", "cave_spider",
                 "slime", "magma_cube", "enderman", "guardian", "elder_guardian" -> ARMOR_T2M;
            default -> ARMOR_T2P;
        };
    }

    private static void rollArmorDrop(MinecraftServer server, ServerPlayerEntity killer, LivingEntity entity, int typeId) {
        boolean elite = entity.getCommandTags().contains("e2_elite");
        double t2chance, t3chance;
        if (elite) { t2chance = 0.15; t3chance = 0.04; }
        else if (typeId >= 12 && typeId <= 17) { t2chance = 0.08; t3chance = 0.01; }
        else { t2chance = 0.02; t3chance = 0.0; }
        String pick = null;
        if (t3chance > 0 && RAND.nextDouble() < t3chance) {
            pick = ARMOR_T3[RAND.nextInt(ARMOR_T3.length)];
        } else if (RAND.nextDouble() < t2chance) {
            String[] set = thematicT2(Registries.ENTITY_TYPE.getId(entity.getType()).getPath());
            pick = set[RAND.nextInt(set.length)];
        }
        if (pick == null) return;
        String snbt = ItemData.SNBT.get(pick);
        if (snbt != null) Eiv2Spawn.runSilent(server, "give " + killer.getName().getString() + " " + snbt + " 1");
    }

    private static void setAttr(LivingEntity living, RegistryEntry<EntityAttribute> attr, double value) {
        var inst = living.getAttributeInstance(attr);
        if (inst != null) inst.setBaseValue(value);
    }

    private static String fmt(double v) {
        return String.format(Locale.US, "%.1f", v);
    }
}
