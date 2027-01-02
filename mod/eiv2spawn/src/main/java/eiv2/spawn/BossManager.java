package eiv2.spawn;

import net.minecraft.entity.Entity;
import net.minecraft.entity.LivingEntity;
import net.minecraft.entity.SpawnReason;
import net.minecraft.entity.attribute.EntityAttribute;
import net.minecraft.entity.attribute.EntityAttributes;
import net.minecraft.entity.boss.BossBar;
import net.minecraft.entity.boss.ServerBossBar;
import net.minecraft.entity.effect.StatusEffectInstance;
import net.minecraft.entity.effect.StatusEffects;
import net.minecraft.entity.mob.SlimeEntity;
import net.minecraft.nbt.NbtCompound;
import net.minecraft.registry.Registries;
import net.minecraft.scoreboard.ScoreHolder;
import net.minecraft.registry.entry.RegistryEntry;
import net.minecraft.server.MinecraftServer;
import net.minecraft.server.network.ServerPlayerEntity;
import net.minecraft.server.world.ServerWorld;
import net.minecraft.text.Text;
import net.minecraft.util.Formatting;
import net.minecraft.util.Identifier;
import net.minecraft.util.math.Vec3d;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.UUID;

/**
 * Боссы Эйвара II живут в моде (раньше были в датапаке: boss_spawn/land/ai/death/reward).
 * Спавн ванильного типа босса у арены с падением с высоты, боссбар, скиллы по тикам,
 * фазы/ярость, смерть и награды (XP/монеты по биту e2_bk, пити за 8 убийств) — всё здесь.
 * Датапак по-прежнему даёт: лут-таблицы мобов, бой (комбат по e2_typeid/e2_mlvl),
 * неймплейты и levelup/vacuum-функции, которые мод дёргает командами.
 */
public class BossManager {

    private static class Def {
        final String key, et, name, loc, pityGive;
        final int typeId, lvl, hp, pd, arm, resp, xp, money, bit, questStage;
        final double spd, scale, x, y, z;

        Def(String key, String et, String name, String loc, int typeId, int lvl, int hp, int pd, int arm,
            double spd, double scale, int resp, int xp, int money, int bit, int questStage,
            int x, int y, int z, String pityGive) {
            this.key = key; this.et = et; this.name = name; this.loc = loc;
            this.typeId = typeId; this.lvl = lvl; this.hp = hp; this.pd = pd; this.arm = arm;
            this.spd = spd; this.scale = scale; this.resp = resp; this.xp = xp; this.money = money;
            this.bit = bit; this.questStage = questStage;
            this.x = x; this.y = y; this.z = z; this.pityGive = pityGive;
        }
    }

    private static class Meteor {
        double x, y, z;
        int ticks;
        final UUID bossId;
        Meteor(double x, double y, double z, int ticks, UUID bossId) {
            this.x = x; this.y = y; this.z = z; this.ticks = ticks; this.bossId = bossId;
        }
    }

    private static class State {
        final Def def;
        UUID id = null;
        boolean alive = false, handled = false;
        int age = 0, ab = 0, ab2 = 0, respawnTimer = 0, shstage = 0, shieldCd = 0;
        boolean phase1 = false, phase2 = false, enraged = false, shieldUp = false;
        ServerBossBar bar = null;
        final List<Meteor> meteors = new ArrayList<>();
        State(Def def) { this.def = def; }
    }

    // точки/статы — те же, что были в датапаке (BOSS_PTS + BOSSES в gen_eiv2.py)
    private static final Def[] DEFS = {
            new Def("mage", "wither_skeleton", "Хранитель Маяка", "Порт · северная гавань", 21, 3, 120, 8, 3, 0.34, 1.35, 300, 136, 200, 1, 4, 991, 69, 48, "minecraft:netherite_boots[minecraft:custom_data={\"e2_item\":\"leg_boots\",\"e2_tier\":4,\"e2_enh\":0,\"e2_dp\":0,\"e2_dm\":0,\"e2_crit\":0,\"e2_vamp\":0,\"e2_tag\":0,\"e2_par\":4,\"e2_marm\":12,\"e2_res\":3,\"e2_hp\":10},minecraft:custom_model_data={\"floats\":[1036.0f]},minecraft:custom_name='{\"text\":\"Боты Хранителя\",\"color\":\"gold\",\"italic\":false}',minecraft:lore=['{\"text\":\"Броня\",\"color\":\"gray\",\"italic\":false}','{\"text\":\"\",\"color\":\"gray\",\"italic\":false}','{\"text\":\"🛡 Физ. броня: +4\",\"color\":\"white\",\"italic\":false}','{\"text\":\"🔮 Маг. броня: +12\",\"color\":\"blue\",\"italic\":false}','{\"text\":\"✺ Сопротивление: +3\",\"color\":\"gray\",\"italic\":false}','{\"text\":\"❤ Здоровье: +10\",\"color\":\"green\",\"italic\":false}'],minecraft:unbreakable={}] 1"),
            new Def("hybrid", "vindicator", "Страж Карьера", "Карьер · запад", 22, 4, 150, 9, 5, 0.30, 1.2, 300, 187, 300, 2, 5, 914, 53, 71, "minecraft:netherite_chestplate[minecraft:custom_data={\"e2_item\":\"leg_chest\",\"e2_tier\":4,\"e2_enh\":0,\"e2_dp\":0,\"e2_dm\":0,\"e2_crit\":0,\"e2_vamp\":0,\"e2_tag\":0,\"e2_par\":14,\"e2_marm\":14,\"e2_res\":4,\"e2_hp\":20},minecraft:custom_model_data={\"floats\":[1034.0f]},minecraft:custom_name='{\"text\":\"Нагрудник Стража\",\"color\":\"gold\",\"italic\":false}',minecraft:lore=['{\"text\":\"Броня\",\"color\":\"gray\",\"italic\":false}','{\"text\":\"\",\"color\":\"gray\",\"italic\":false}','{\"text\":\"🛡 Физ. броня: +14\",\"color\":\"white\",\"italic\":false}','{\"text\":\"🔮 Маг. броня: +14\",\"color\":\"blue\",\"italic\":false}','{\"text\":\"✺ Сопротивление: +4\",\"color\":\"gray\",\"italic\":false}','{\"text\":\"❤ Здоровье: +20\",\"color\":\"green\",\"italic\":false}'],minecraft:unbreakable={}] 1"),
            new Def("phys", "ravager", "Громила Залива", "Пирс · залив", 23, 4, 180, 9, 4, 0.28, 1.35, 300, 238, 400, 4, 5, 1070, 85, 94, "minecraft:netherite_leggings[minecraft:custom_data={\"e2_item\":\"leg_legs\",\"e2_tier\":4,\"e2_enh\":0,\"e2_dp\":0,\"e2_dm\":0,\"e2_crit\":0,\"e2_vamp\":0,\"e2_tag\":0,\"e2_par\":16,\"e2_marm\":6,\"e2_res\":3,\"e2_hp\":16},minecraft:custom_model_data={\"floats\":[1035.0f]},minecraft:custom_name='{\"text\":\"Поножи Колосса\",\"color\":\"gold\",\"italic\":false}',minecraft:lore=['{\"text\":\"Броня\",\"color\":\"gray\",\"italic\":false}','{\"text\":\"\",\"color\":\"gray\",\"italic\":false}','{\"text\":\"🛡 Физ. броня: +16\",\"color\":\"white\",\"italic\":false}','{\"text\":\"🔮 Маг. броня: +6\",\"color\":\"blue\",\"italic\":false}','{\"text\":\"✺ Сопротивление: +3\",\"color\":\"gray\",\"italic\":false}','{\"text\":\"❤ Здоровье: +16\",\"color\":\"green\",\"italic\":false}'],minecraft:unbreakable={}] 1"),
            new Def("baron", "blaze", "Хозяйка Глубин", "Южный берег", 24, 4, 240, 9, 6, 0.32, 1.0, 600, 374, 800, 8, 5, 1040, 71, 283, "minecraft:netherite_helmet[minecraft:custom_data={\"e2_item\":\"leg_helm\",\"e2_tier\":4,\"e2_enh\":0,\"e2_dp\":0,\"e2_dm\":0,\"e2_crit\":0,\"e2_vamp\":0,\"e2_tag\":0,\"e2_par\":8,\"e2_marm\":16,\"e2_res\":4,\"e2_hp\":14},minecraft:custom_model_data={\"floats\":[1033.0f]},minecraft:custom_name='{\"text\":\"Корона Бездны\",\"color\":\"gold\",\"italic\":false}',minecraft:lore=['{\"text\":\"Броня\",\"color\":\"gray\",\"italic\":false}','{\"text\":\"\",\"color\":\"gray\",\"italic\":false}','{\"text\":\"🛡 Физ. броня: +8\",\"color\":\"white\",\"italic\":false}','{\"text\":\"🔮 Маг. броня: +16\",\"color\":\"blue\",\"italic\":false}','{\"text\":\"✺ Сопротивление: +4\",\"color\":\"gray\",\"italic\":false}','{\"text\":\"❤ Здоровье: +14\",\"color\":\"green\",\"italic\":false}'],minecraft:unbreakable={}] 1"),
            new Def("raid", "warden", "Архаэль, Утопший Бог", "Кольцевая арена · Врата в Бездну", 25, 5, 350, 10, 7, 0.30, 1.2, 1200, 510, 2000, 16, 0, 902, 69, 304, "minecraft:echo_shard[minecraft:custom_data={\"e2_item\":\"essence_fallen\",\"e2_tier\":5,\"e2_enh\":0,\"e2_dp\":0,\"e2_dm\":0,\"e2_crit\":0,\"e2_vamp\":0,\"e2_tag\":0,\"e2_par\":0,\"e2_marm\":0,\"e2_res\":0,\"e2_hp\":0},minecraft:custom_model_data={\"floats\":[2047.0f]},minecraft:custom_name='{\"text\":\"Эссенция падшего\",\"color\":\"light_purple\",\"italic\":false}',minecraft:lore=['{\"text\":\"Материал • Ресурс\",\"color\":\"gray\",\"italic\":false}','{\"text\":\"\",\"color\":\"gray\",\"italic\":false}'],minecraft:unbreakable={}] 1"),
            new Def("storm", "breeze", "Владыка Штормов", "Вулканические пустоши · восток", 26, 6, 430, 11, 6, 0.30, 1.2, 900, 880, 2600, 32, 11, 1330, 72, 90, "minecraft:netherite_sword[minecraft:custom_data={\"e2_item\":\"sword_abyss\",\"e2_tier\":4,\"e2_enh\":0,\"e2_dp\":100,\"e2_dm\":0,\"e2_crit\":16,\"e2_vamp\":16,\"e2_tag\":0,\"e2_par\":0,\"e2_marm\":0,\"e2_res\":0,\"e2_hp\":0},minecraft:custom_model_data={\"floats\":[2080.0f]},minecraft:custom_name='{\"text\":\"Клинок Бездны\",\"color\":\"light_purple\",\"italic\":false}',minecraft:lore=[{\"text\":\"Меч • Мечник\",\"color\":\"gray\",\"italic\":false},{\"text\":\"\",\"color\":\"gray\",\"italic\":false},{\"text\":\"⚔ Физ. урон: 10\",\"color\":\"red\",\"italic\":false},{\"text\":\"💥 Крит: 16%\",\"color\":\"yellow\",\"italic\":false},{\"text\":\"🩸 Вампиризм: 16%\",\"color\":\"dark_red\",\"italic\":false}],minecraft:attribute_modifiers=[{\"type\":\"minecraft:attack_damage\",\"amount\":9.0f,\"operation\":\"add_value\",\"id\":\"e2:sword_abyss_atk\",\"slot\":\"mainhand\"},{\"type\":\"minecraft:attack_damage\",\"amount\":0.0f,\"operation\":\"add_value\",\"id\":\"e2:sword_abyss_mag\",\"slot\":\"mainhand\"},{\"type\":\"minecraft:attack_speed\",\"amount\":-2.4f,\"operation\":\"add_value\",\"id\":\"e2:sword_abyss_spd\",\"slot\":\"mainhand\"}],minecraft:unbreakable={}] 1"),
            new Def("colossus", "creaking", "Морозный колосс", "Мёрзлые земли · север", 27, 7, 580, 12, 9, 0.24, 1.6, 900, 1090, 3400, 64, 11, 960, 70, 480, "minecraft:netherite_axe[minecraft:custom_data={\"e2_item\":\"axe_abyss\",\"e2_tier\":4,\"e2_enh\":0,\"e2_dp\":102,\"e2_dm\":0,\"e2_crit\":12,\"e2_vamp\":20,\"e2_tag\":0,\"e2_par\":0,\"e2_marm\":0,\"e2_res\":0,\"e2_hp\":0},minecraft:custom_model_data={\"floats\":[2081.0f]},minecraft:custom_name='{\"text\":\"Секира Бездны\",\"color\":\"light_purple\",\"italic\":false}',minecraft:lore=[{\"text\":\"Топор • Танк\",\"color\":\"gray\",\"italic\":false},{\"text\":\"\",\"color\":\"gray\",\"italic\":false},{\"text\":\"⚔ Физ. урон: 10.2\",\"color\":\"red\",\"italic\":false},{\"text\":\"💥 Крит: 12%\",\"color\":\"yellow\",\"italic\":false},{\"text\":\"🩸 Вампиризм: 20%\",\"color\":\"dark_red\",\"italic\":false}],minecraft:attribute_modifiers=[{\"type\":\"minecraft:attack_damage\",\"amount\":9.2f,\"operation\":\"add_value\",\"id\":\"e2:axe_abyss_atk\",\"slot\":\"mainhand\"},{\"type\":\"minecraft:attack_damage\",\"amount\":0.0f,\"operation\":\"add_value\",\"id\":\"e2:axe_abyss_mag\",\"slot\":\"mainhand\"},{\"type\":\"minecraft:attack_speed\",\"amount\":-2.4f,\"operation\":\"add_value\",\"id\":\"e2:axe_abyss_spd\",\"slot\":\"mainhand\"}],minecraft:unbreakable={}] 1"),
            new Def("broodmother", "shulker", "Матерь Панцирей", "Глубокие топи · юг", 28, 8, 650, 13, 7, 0.20, 1.3, 1200, 1380, 4400, 128, 11, 990, 66, -300, "minecraft:blaze_rod[minecraft:custom_data={\"e2_item\":\"staff_abyss\",\"e2_tier\":4,\"e2_enh\":0,\"e2_dp\":0,\"e2_dm\":92,\"e2_crit\":14,\"e2_vamp\":16,\"e2_tag\":0,\"e2_par\":0,\"e2_marm\":0,\"e2_res\":0,\"e2_hp\":0},minecraft:custom_model_data={\"floats\":[2082.0f]},minecraft:custom_name='{\"text\":\"Посох Бездны\",\"color\":\"light_purple\",\"italic\":false}',minecraft:lore=[{\"text\":\"Посох • Маг\",\"color\":\"gray\",\"italic\":false},{\"text\":\"\",\"color\":\"gray\",\"italic\":false},{\"text\":\"✦ Маг. урон: 9.2\",\"color\":\"light_purple\",\"italic\":false},{\"text\":\"💥 Крит: 14%\",\"color\":\"yellow\",\"italic\":false},{\"text\":\"🩸 Вампиризм: 16%\",\"color\":\"dark_red\",\"italic\":false}],minecraft:attribute_modifiers=[{\"type\":\"minecraft:attack_damage\",\"amount\":-1.0f,\"operation\":\"add_value\",\"id\":\"e2:staff_abyss_atk\",\"slot\":\"mainhand\"},{\"type\":\"minecraft:attack_damage\",\"amount\":9.2f,\"operation\":\"add_value\",\"id\":\"e2:staff_abyss_mag\",\"slot\":\"mainhand\"},{\"type\":\"minecraft:attack_speed\",\"amount\":-2.4f,\"operation\":\"add_value\",\"id\":\"e2:staff_abyss_spd\",\"slot\":\"mainhand\"}],minecraft:unbreakable={}] 1"),
            new Def("nightlord", "phantom", "Повелитель Ночи", "Разбойничьи дороги · запад", 29, 8, 720, 13, 6, 0.34, 1.4, 1200, 1620, 5400, 256, 11, 660, 70, 120, "minecraft:netherite_sword[minecraft:custom_data={\"e2_item\":\"sword_abyss\",\"e2_tier\":4,\"e2_enh\":0,\"e2_dp\":100,\"e2_dm\":0,\"e2_crit\":16,\"e2_vamp\":16,\"e2_tag\":0,\"e2_par\":0,\"e2_marm\":0,\"e2_res\":0,\"e2_hp\":0},minecraft:custom_model_data={\"floats\":[2080.0f]},minecraft:custom_name='{\"text\":\"Клинок Бездны\",\"color\":\"light_purple\",\"italic\":false}',minecraft:lore=[{\"text\":\"Меч • Мечник\",\"color\":\"gray\",\"italic\":false},{\"text\":\"\",\"color\":\"gray\",\"italic\":false},{\"text\":\"⚔ Физ. урон: 10\",\"color\":\"red\",\"italic\":false},{\"text\":\"💥 Крит: 16%\",\"color\":\"yellow\",\"italic\":false},{\"text\":\"🩸 Вампиризм: 16%\",\"color\":\"dark_red\",\"italic\":false}],minecraft:attribute_modifiers=[{\"type\":\"minecraft:attack_damage\",\"amount\":9.0f,\"operation\":\"add_value\",\"id\":\"e2:sword_abyss_atk\",\"slot\":\"mainhand\"},{\"type\":\"minecraft:attack_damage\",\"amount\":0.0f,\"operation\":\"add_value\",\"id\":\"e2:sword_abyss_mag\",\"slot\":\"mainhand\"},{\"type\":\"minecraft:attack_speed\",\"amount\":-2.4f,\"operation\":\"add_value\",\"id\":\"e2:sword_abyss_spd\",\"slot\":\"mainhand\"}],minecraft:unbreakable={}] 1"),
            new Def("abyss", "ghast", "Сердце Бездны", "Дальний юго-восток · Врата Бездны", 30, 9, 950, 14, 8, 0.26, 1.6, 1800, 2080, 8000, 512, 0, 1340, 70, -300, "minecraft:echo_shard[minecraft:custom_data={\"e2_item\":\"essence_fallen\",\"e2_tier\":5,\"e2_enh\":0,\"e2_dp\":0,\"e2_dm\":0,\"e2_crit\":0,\"e2_vamp\":0,\"e2_tag\":0,\"e2_par\":0,\"e2_marm\":0,\"e2_res\":0,\"e2_hp\":0},minecraft:custom_model_data={\"floats\":[2047.0f]},minecraft:custom_name='{\"text\":\"Эссенция падшего\",\"color\":\"light_purple\",\"italic\":false}',minecraft:lore=['{\"text\":\"Материал • Ресурс\",\"color\":\"gray\",\"italic\":false}','{\"text\":\"\",\"color\":\"gray\",\"italic\":false}'],minecraft:unbreakable={}] 1"),
    };

    private static final State[] STATES = new State[DEFS.length];
    static {
        for (int i = 0; i < DEFS.length; i++) STATES[i] = new State(DEFS[i]);
    }

    private static int tickCounter = 0;

    public static void reset() {
        tickCounter = 0;
        for (State st : STATES) {
            resetAlive(st);
            st.respawnTimer = 0;
        }
    }

    private static void resetAlive(State st) {
        st.id = null;
        st.alive = false;
        st.handled = false;
        st.age = 0;
        st.ab = 0;
        st.ab2 = 0;
        st.shstage = 0;
        st.shieldCd = 0;
        st.phase1 = false;
        st.phase2 = false;
        st.enraged = false;
        st.shieldUp = false;
        st.meteors.clear();
        hideBar(st);
    }

    /** Старые тела боссов из сейва мира (напр. бывший визер баронессы): тип не совпадает с Def — выкидываем один раз при старте. */
    private static void cleanupLegacy(ServerWorld world) {
        try {
            List<Entity> dead = new ArrayList<>();
            for (Entity e : world.iterateEntities()) {
                // v65: плавающие подписи арен убраны полностью — старые стенды из сейва долой
                boolean isLabel = e.getCommandTags().contains("e2_boss_lbl");
                if (!isLabel) for (String t : e.getCommandTags()) if (t.startsWith("e2_lbl_")) { isLabel = true; break; }
                if (isLabel) { dead.add(e); continue; }
                for (Def d : DEFS) {
                    if (e.getCommandTags().contains("e2_boss_" + d.key)
                            && !Registries.ENTITY_TYPE.getId(e.getType()).equals(Identifier.of("minecraft", d.et))) {
                        dead.add(e);
                        Eiv2Spawn.LOGGER.warn("EIV2Spawn: removed legacy boss body " + d.key + " type=" + Registries.ENTITY_TYPE.getId(e.getType()));
                        break;
                    }
                }
                // старый визер из сейва: тип + общий тег босса или имя с Хозяйкой
                if (!dead.contains(e) && Registries.ENTITY_TYPE.getId(e.getType()).equals(Identifier.of("minecraft", "wither"))) {
                    boolean tag = e.getCommandTags().contains("e2_boss") || e.getCommandTags().contains("e2_boss_baron") || e.getCommandTags().contains("e2_mob"); // v79
                    String nm = e.getCustomName() != null ? e.getCustomName().getString() : "";
                    // v84: мод визеров не спавнит — любой визер у арены Хозяйки (1040,71,283) это легаси-тело из сейва
                    double ax = e.getX() - 1040, ay = e.getY() - 71, az = e.getZ() - 283;
                    boolean atArena = ax * ax + ay * ay + az * az <= 64.0 * 64.0;
                    if (tag || nm.contains("Хозяйка") || atArena) {
                        dead.add(e);
                        Eiv2Spawn.LOGGER.warn("EIV2Spawn: removed legacy wither body name=" + nm);
                    }
                }
            }
            for (Entity e : dead) e.discard();
        } catch (Throwable ex) {
            Eiv2Spawn.LOGGER.error("EIV2Spawn: legacy boss cleanup error", ex);
        }
    }

    public static void onServerTick(MinecraftServer server) {
        ServerWorld world = server.getOverworld();
        if (world == null) return;
        try {
            // старый визер/подписи из сейва: скан каждые 10 сек ВСЕГДА (v82: раньше после первой минуты — раз в 60 сек,
            // и легаси-визер Хозяйки с баром/табличкой успевал висеть до минуты при подходе к арене)
            if (tickCounter % 200 == 0) cleanupLegacy(world);
            for (State st : STATES) tickState(server, world, st);
            tickCounter++;
        } catch (Throwable ex) {
            Eiv2Spawn.LOGGER.error("EIV2Spawn: BossManager tick error", ex);
        }
    }

    private static void tickState(MinecraftServer server, ServerWorld world, State st) {
        Def d = st.def;
        tickMeteors(server, world, st);
        LivingEntity boss = resolve(world, st);
        if (boss != null && !st.handled && (boss.isDead() || boss.getHealth() <= 0f)) {
            handleDeath(server, world, st);
            return;
        }
        if (boss != null) {
            // v110: оверхед-HP босса включён (CombatManager.updateNameplate) — имя больше не сносим каждый тик
            st.alive = true;
            st.age++;
            if (st.age < 80) boss.fallDistance = 0F;
            // пришпориваем босса к арене: ушёл дальше 48 блоков от якоря — телепорт обратно (босс не ходит по городу)
            {
                double lx = boss.getX() - d.x, ly = boss.getY() - d.y, lz = boss.getZ() - d.z;
                if (lx * lx + ly * ly + lz * lz > 24.0 * 24.0) { // v110: поводок босса 24 бл. (было 48 — уходил в город)
                    boss.setPosition(d.x, d.y + 2, d.z);
                    boss.setVelocity(Vec3d.ZERO);
                    boss.fallDistance = 0F;
                }
            }
            // v65: раньше босс исчезал через 5 сек, если игрок отошёл >40 от ЯКОРЯ (середина боя!)
            if (st.age >= 1200 && nearestDist(world, boss.getX(), boss.getY(), boss.getZ()) > 60) {
                boss.discard();
                resetAlive(st);
                st.respawnTimer = d.resp;
                return;
            }
            if (tickCounter % 10 == 0) updateBar(world, st, boss); // троттлинг пакетов боссбара
            runSkills(server, world, st, boss);
            return;
        }
        if (st.alive) { // сущность пропала без смерти
            resetAlive(st);
            st.respawnTimer = d.resp;
            return;
        }
        if (st.respawnTimer > 0) {
            st.respawnTimer--;
            return;
        }
        if (tickCounter % 20 == 0) { // v110: усыновляем тело из сейва уже с 48 бл. (было 20 — босс стоял без бара/скиллов)
            double nd = nearestDist(world, d.x, d.y, d.z);
            if (nd <= 48 && tryAdopt(world, st)) {
                // тело подхвачено: бар и HP синхронизируются в updateBar внутри tryAdopt
            } else if (nd <= 20) {
                spawnBoss(server, world, st);
            }
        }
    }

    private static LivingEntity resolve(ServerWorld world, State st) {
        if (st.id == null) return null;
        Entity e = world.getEntity(st.id);
        if (e instanceof LivingEntity le && !e.isRemoved()) return le;
        return null;
    }

    private static boolean tryAdopt(ServerWorld world, State st) {
        for (Entity e : world.iterateEntities()) {
            if (e instanceof LivingEntity le && !le.isDead() && e.getCommandTags().contains("e2_boss_" + st.def.key)
                    && Registries.ENTITY_TYPE.getId(e.getType()).equals(Identifier.of("minecraft", st.def.et))) {
                st.id = e.getUuid();
                st.alive = true;
                st.handled = false;
                st.age = 0;
                ensureBar(st);
                updateBar(world, st, le); // v110: сразу синхронизировать имя/процент/игроков бара
                return true;
            }
        }
        return false;
    }

    // ---------- спавн ----------

    private static void spawnBoss(MinecraftServer server, ServerWorld world, State st) {
        Def d = st.def;
        try {
            var type = Registries.ENTITY_TYPE.get(Identifier.of("minecraft", d.et));
            if (type == null) { st.respawnTimer = 40; return; }
            Entity created = type.create(world, SpawnReason.COMMAND);
            if (!(created instanceof LivingEntity boss)) { st.respawnTimer = 40; return; }
            NbtCompound pnbt = new NbtCompound();
            pnbt.putBoolean("PersistenceRequired", true);
            boss.readNbt(pnbt);
            boss.setPosition(d.x, d.y + (d.key.equals("baron") ? 3 : 40), d.z); // падение с неба; blaze не падает — у земли
            boss.setSilent(true);
            boss.addCommandTag("e2_tmp");
            boss.addCommandTag("e2_mob");
            boss.addCommandTag("e2_boss");
            boss.addCommandTag("e2_boss_" + d.key);
            double hpEff = d.hp, atkEff = CombatManager.mobDamage(d.pd, d.lvl); // v104: ×1.5 + рост по уровню
            if (EventManager.bloodMoonActive()) { hpEff *= 1.3; atkEff *= 1.4; } // v85: кровавая луна усиливает и свежих боссов
            setAttr(boss, EntityAttributes.MAX_HEALTH, hpEff);
            setAttr(boss, EntityAttributes.ATTACK_DAMAGE, atkEff);
            setAttr(boss, EntityAttributes.ARMOR, d.arm);
            setAttr(boss, EntityAttributes.KNOCKBACK_RESISTANCE, 1.0);
            setAttr(boss, EntityAttributes.FOLLOW_RANGE, 32.0);
            setAttr(boss, EntityAttributes.MOVEMENT_SPEED, d.spd);
            setAttr(boss, EntityAttributes.SCALE, d.scale);
            boss.setHealth((float) hpEff);
            boss.addStatusEffect(new StatusEffectInstance(StatusEffects.FIRE_RESISTANCE, StatusEffectInstance.INFINITE, 0, false, false));
            // v78: оверхед-надпись босса убрана по просьбе игрока
            if (!world.spawnEntity(boss)) { st.respawnTimer = 10; return; }
            initScores(server, boss, d.typeId, d.lvl, (int) Math.round(hpEff));
            String anchor = (int) d.x + " " + (int) d.y + " " + (int) d.z;
            dispatch(server, "execute positioned " + anchor + " run tellraw @a[distance=..80] [{\"text\":\"⚔ Появился босс: " + d.name + " (Lv" + d.lvl + ")\",\"color\":\"red\",\"bold\":true}]");
            dispatch(server, "execute positioned " + anchor + " run playsound minecraft:entity." + d.et + ".ambient master @a[distance=..60] ~ ~ ~");
            st.id = boss.getUuid();
            st.alive = true;
            st.handled = false;
            st.age = 0;
            st.ab = 0;
            st.ab2 = 0;
            st.shstage = 0;
            st.shieldCd = 0;
            st.phase1 = false;
            st.phase2 = false;
            st.enraged = false;
            st.shieldUp = false;
            st.meteors.clear();
            st.respawnTimer = 0;
            ensureBar(st);
            if (st.bar != null) { st.bar.setVisible(true); st.bar.setPercent(1.0f); }
        } catch (Throwable ex) {
            Eiv2Spawn.LOGGER.error("EIV2Spawn: boss spawn failed " + d.key, ex);
            st.respawnTimer = 40;
        }
    }

    /** Инит скора напрямую через API + prep по временному тегу e2init (порядок как summon_inline: prep до e2_lasthp). */
    private static void initScores(MinecraftServer server, LivingEntity e, int typeId, int lvl, int hp) {
        setScore(server, e, "e2_typeid", typeId);
        setScore(server, e, "e2_mlvl", lvl);
        setScore(server, e, "e2_hx", (int) Math.round(e.getX() * 10));
        setScore(server, e, "e2_hy", (int) Math.round(e.getY() * 10));
        setScore(server, e, "e2_hz", (int) Math.round(e.getZ() * 10));
        CombatManager.updateNameplate(server, e); // v74: неймплейт в моде (бывш. combat_nameplate_prep)
        setScore(server, e, "e2_lasthp", hp * 10);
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

    /** Призыв фазы босса (те же статы, что summon_inline в датапаке). */
    private static void summonAdd(MinecraftServer server, ServerWorld world, LivingEntity boss,
                                  String et, int hp, int pd, int arm, double spd, double scale,
                                  int typeId, int lvl, String... extraTags) {
        try {
            var type = Registries.ENTITY_TYPE.get(Identifier.of("minecraft", et));
            if (type == null) return;
            Entity created = type.create(world, SpawnReason.COMMAND);
            if (!(created instanceof LivingEntity le)) return;
            NbtCompound pnbt = new NbtCompound();
            pnbt.putBoolean("PersistenceRequired", true);
            le.readNbt(pnbt);
            le.setPosition(boss.getX(), boss.getY(), boss.getZ());
            le.setSilent(true);
            le.addCommandTag("e2_mob");
            for (String t : extraTags) le.addCommandTag(t);
            if (le instanceof SlimeEntity slime) slime.setSize(1, false); // v65: до атрибутов, иначе max_health пересчитается в размер^2
            setAttr(le, EntityAttributes.MAX_HEALTH, hp);
            setAttr(le, EntityAttributes.ATTACK_DAMAGE, CombatManager.mobDamage(pd, lvl)); // v104
            setAttr(le, EntityAttributes.ARMOR, arm);
            setAttr(le, EntityAttributes.KNOCKBACK_RESISTANCE, 1.0);
            setAttr(le, EntityAttributes.FOLLOW_RANGE, 32.0);
            setAttr(le, EntityAttributes.MOVEMENT_SPEED, spd);
            setAttr(le, EntityAttributes.SCALE, scale);
            setAttr(le, EntityAttributes.MAX_HEALTH, hp);
            le.setHealth(hp);
            le.addStatusEffect(new StatusEffectInstance(StatusEffects.FIRE_RESISTANCE, StatusEffectInstance.INFINITE, 0, false, false));
            if (!world.spawnEntity(le)) return;
            initScores(server, le, typeId, lvl, hp);
        } catch (Throwable ex) {
            Eiv2Spawn.LOGGER.error("EIV2Spawn: boss add summon failed " + et, ex);
        }
    }

    // ---------- смерть и награды ----------

    private static void handleDeath(MinecraftServer server, ServerWorld world, State st) {
        Def d = st.def;
        st.handled = true;
        for (ServerPlayerEntity p : world.getPlayers(pl -> true)) {
            double dx = p.getX() - d.x, dy = p.getY() - d.y, dz = p.getZ() - d.z;
            if (dx * dx + dy * dy + dz * dz > 45.0 * 45.0) continue;
            rewardPlayer(server, p, d);
        }
        String anchor = (int) d.x + " " + (int) d.y + " " + (int) d.z;
        dispatch(server, "execute positioned " + anchor + " run tellraw @a[distance=..90] [{\"text\":\"🏆 Босс повержен: " + d.name + " !\",\"color\":\"gold\",\"bold\":true}]");
        dispatch(server, "execute positioned " + anchor + " run playsound minecraft:ui.toast.challenge_complete master @a[distance=..45] ~ ~ ~");
        resetAlive(st);
        st.respawnTimer = d.resp;
    }

    private static void rewardPlayer(MinecraftServer server, ServerPlayerEntity p, Def d) {
        int bk = score(p, "e2_bk");
        boolean full = (bk & d.bit) == 0; // первый раз по боссу — полная награда, дальше 1/5 XP и 1/3 монет
        int xp = full ? d.xp : d.xp / 5;
        int money = full ? d.money : d.money / 3;
        if (EventManager.bloodMoonActive()) { xp *= 2; money *= 2; } // v85: кровавая луна — награды x2
        runAs(server, p, "scoreboard players add @s e2_k" + d.typeId + " 1"); // v85: бестиарий
        try { // v85: дейлик Млады «Повергни любого босса»
            if (PlayerStats.getScore(server, p, "e2_daily") == 4 && PlayerStats.getScore(server, p, "e2_dprog") < 1) {
                PlayerStats.setScore(server, p, "e2_dprog", 1);
            }
        } catch (Throwable ignored) { }
        runAs(server, p, "scoreboard players add @s e2_xp " + xp);
        runAs(server, p, "scoreboard players add @s e2_money " + money);
        if (full) runAs(server, p, "scoreboard players set @s e2_bk " + (bk | d.bit));
        int pit = score(p, "e2_pit_" + d.key);
        if (pit + 1 >= 8) {
            runAs(server, p, "scoreboard players set @s e2_pit_" + d.key + " 0");
            runAs(server, p, "give @s " + d.pityGive);
            if (d.key.equals("raid")) {
                runAs(server, p, "tellraw @s [{\"text\":\"Гарантированная награда: Эссенция падшего!\",\"color\":\"gold\"}]");
            } else {
                runAs(server, p, "tellraw @s [{\"text\":\"🎁 Гарантированная легендарная часть за 8 убийств босса!\",\"color\":\"gold\",\"bold\":true}]");
                runAs(server, p, "playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.3");
            }
        } else {
            runAs(server, p, "scoreboard players set @s e2_pit_" + d.key + " " + (pit + 1));
        }
        // v104: с боссов падает штормовая броня t3 (35% — случайная часть сета)
        if (Math.random() < 0.35) {
            String[] t3 = {"helm_t3", "chest_t3", "legs_t3", "boots_t3"};
            String snbt104 = ItemData.SNBT.get(t3[(int) (Math.random() * t3.length)]);
            if (snbt104 != null) runAs(server, p, "give @s " + snbt104 + " 1");
        }
        if (d.key.equals("raid")) {
            runAs(server, p, "scoreboard players add @s e2_raidkills 1");
            int rec = score(p, "e2_recipes");
            if ((rec & (1 << 25)) == 0) runAs(server, p, "scoreboard players set @s e2_recipes " + (rec | (1 << 25)));
            runAs(server, p, "tellraw @s [{\"text\":\"🔓 Открыты рецепты артефактов у Алхимика!\",\"color\":\"light_purple\"}]");
        }
        if (d.questStage > 0 && score(p, "e2_qstage") == d.questStage) {
            QuestProgress.credit(server, p); // v77: прогресс квеста в Java
        }
        // v74: levelup_check в датапаке нет с v73 — повышение уровня обрабатывает PlayerStats по e2_xp
        CombatManager.scheduleVacuum(p); // v74: вакуум в моде (бывш. combat_vacuum)
    }

    /** Команда от лица игрока (без селекторов @e[uuid=...] — они молча не матчились). */
    private static int runAs(MinecraftServer server, ServerPlayerEntity p, String cmd) {
        try {
            server.getCommandManager().executeWithPrefix(p.getCommandSource().withLevel(4).withSilent(), cmd);
            return 1;
        } catch (Throwable ex) {
            Eiv2Spawn.LOGGER.error("EIV2Spawn: boss runAs failed: " + cmd, ex);
            return 0;
        }
    }

    // ---------- боссбар ----------

    private static Text barTitle(Def d, int hp, int max) { // v104: заголовок боссбара с цифрами HP
        return Text.literal("Lv" + d.lvl + " " + d.name + "  ")
                .append(Text.literal("❤" + hp + "/" + max).formatted(Formatting.RED));
    }

    private static void ensureBar(State st) {
        // v104: боссбар возвращён по просьбе игрока (был убран в v78). Архаэль/Сердце Бездны — золотые, остальные красные.
        if (st.bar != null) return;
        BossBar.Color color = (st.def.typeId == 25 || st.def.typeId == 30) ? BossBar.Color.YELLOW : BossBar.Color.RED; // BossBar.Color: GOLD нет, жёлтый
        st.bar = new ServerBossBar(barTitle(st.def, st.def.hp, st.def.hp), color, BossBar.Style.PROGRESS);
        st.bar.setPercent(1.0f);
    }

    private static void hideBar(State st) {
        if (st.bar != null) {
            for (ServerPlayerEntity p : new ArrayList<>(st.bar.getPlayers())) st.bar.removePlayer(p);
            st.bar.setVisible(false);
        }
    }

    private static void updateBar(ServerWorld world, State st, LivingEntity boss) {
        ensureBar(st);
        if (st.bar == null) return; // v78: боссбара нет
        float max = boss.getMaxHealth();
        float pct = max > 0 ? boss.getHealth() / max : 0f;
        st.bar.setPercent(Math.max(0f, Math.min(1f, pct)));
        st.bar.setName(barTitle(st.def, (int) Math.ceil(boss.getHealth()), (int) Math.max(1, Math.round(max)))); // v104: живые цифры HP
        st.bar.setVisible(true);
        List<ServerPlayerEntity> want = new ArrayList<>();
        for (ServerPlayerEntity p : world.getPlayers(pl -> true)) {
            double dx = p.getX() - boss.getX(), dy = p.getY() - boss.getY(), dz = p.getZ() - boss.getZ();
            if (dx * dx + dy * dy + dz * dz <= 60.0 * 60.0) want.add(p);
        }
        for (ServerPlayerEntity p : new ArrayList<>(st.bar.getPlayers())) {
            if (!want.contains(p)) st.bar.removePlayer(p);
        }
        for (ServerPlayerEntity p : want) {
            if (!st.bar.getPlayers().contains(p)) st.bar.addPlayer(p);
        }
    }

    // ---------- скиллы ----------

    private static void runSkills(MinecraftServer server, ServerWorld world, State st, LivingEntity boss) {
        float pct = boss.getMaxHealth() > 0 ? boss.getHealth() * 100f / boss.getMaxHealth() : 100f;
        switch (st.def.key) {
            case "mage" -> skillMage(server, world, st, boss, pct);
            case "hybrid" -> skillHybrid(server, world, st, boss, pct);
            case "phys" -> skillPhys(server, world, st, boss, pct);
            case "baron" -> skillBaron(server, world, st, boss, pct);
            case "raid" -> skillRaid(server, world, st, boss, pct);
            case "storm" -> skillStorm(server, world, st, boss, pct);
            case "colossus" -> skillColossus(server, world, st, boss, pct);
            case "broodmother" -> skillBrood(server, world, st, boss, pct);
            case "nightlord" -> skillNight(server, world, st, boss, pct);
            case "abyss" -> skillAbyss(server, world, st, boss, pct);
            default -> { }
        }
    }

    private static void skillMage(MinecraftServer server, ServerWorld world, State st, LivingEntity boss, float pct) {
        st.ab++;
        if (st.ab == 45) tellNear(server, boss, 30, "[{\"text\":\"Хранитель Маяка вскидывает тёмный клинок!\",\"color\":\"light_purple\"}]");
        if (st.ab == 50) {
            damageNear(server, boss, 7, skillDmg(st, 0.5), "eiv2:magic");
            particleAt(server, boss, "soul", "1", "0.5 0.5 0.5 0.1 26");
            soundAt(server, boss, 30, "entity.wither_skeleton.ambient");
        }
        if (st.ab == 190) { // blink к ближайшему игроку
            String sel = selOf(boss);
            dispatch(server, "execute at " + sel + " run particle minecraft:portal ~ ~1 ~ 0.4 0.4 0.4 0.2 24");
            dispatch(server, "execute at " + sel + " as " + sel + " at @a[sort=nearest,limit=1,distance=..24] run tp @s ~ ~1 ~");
            dispatch(server, "execute at " + sel + " run particle minecraft:portal ~ ~1 ~ 0.4 0.4 0.4 0.2 24");
        }
        if (st.ab >= 240) st.ab = 0;
        if (pct <= 50 && !st.phase1) {
            st.phase1 = true;
            tellNear(server, boss, 30, "[{\"text\":\"Хранитель подпитывается тьмой и зовёт костяную свиту!\",\"color\":\"dark_purple\"}]");
            boss.heal(boss.getMaxHealth() * 0.1f);
            summonAdd(server, world, boss, "wither_skeleton", 40, 5, 2, 0.34, 1.0, 8, 4);
            summonAdd(server, world, boss, "wither_skeleton", 40, 5, 2, 0.34, 1.0, 8, 4);
        }
        if (pct <= 25 && !st.enraged) enrage(server, boss, st, 5, 0.40, 30, "[{\"text\":\"Хранитель в ярости!\",\"color\":\"red\"}]");
    }

    private static void skillHybrid(MinecraftServer server, ServerWorld world, State st, LivingEntity boss, float pct) {
        st.ab++;
        if (st.ab == 60) tellNear(server, boss, 30, "[{\"text\":\"Страж Карьера замахивается секирой...\",\"color\":\"gold\"}]");
        if (st.ab == 70) {
            damageNear(server, boss, 4, skillDmg(st, 0.6), "minecraft:mob_attack");
            particleAt(server, boss, "large_smoke", "0.5", "1 0.3 1 0.1 24");
            soundAt(server, boss, 30, "entity.ravager.attack");
        }
        if (st.ab == 130) {
            damageNear(server, boss, 5, skillDmg(st, 0.35), "eiv2:magic");
            particleAt(server, boss, "witch", "1", "0.6 0.4 0.6 0.1 20");
        }
        if (st.ab >= 200) st.ab = 0;
        if (pct <= 50 && !st.phase1) {
            st.phase1 = true;
            tellNear(server, boss, 30, "[{\"text\":\"Страж Карьера зовёт вепря!\",\"color\":\"gold\"}]");
            summonAdd(server, world, boss, "piglin_brute", 56, 4, 2, 0.30, 1.0, 5, 3);
        }
        if (pct <= 25 && !st.enraged) enrage(server, boss, st, 14, 0.36, 30, "[{\"text\":\"Страж в ярости!\",\"color\":\"red\"}]");
    }

    private static void skillPhys(MinecraftServer server, ServerWorld world, State st, LivingEntity boss, float pct) {
        st.ab++;
        if (st.ab == 55) tellNear(server, boss, 30, "[{\"text\":\"Громила топает землю...\",\"color\":\"red\"}]");
        if (st.ab == 60) {
            damageNear(server, boss, 4, skillDmg(st, 0.9), "minecraft:mob_attack");
            particleAt(server, boss, "large_smoke", "0.5", "1.2 0.3 1.2 0.1 30");
            soundAt(server, boss, 30, "entity.ravager.roar");
        }
        if (st.ab == 150) {
            dispatch(server, "execute at " + selOf(boss) + " run effect give @a[distance=..8] minecraft:slowness 2 1 true");
            tellNear(server, boss, 30, "[{\"text\":\"Громила ревёт! Земля дрожит!\",\"color\":\"red\"}]");
        }
        if (st.ab >= 200) st.ab = 0;
        if (pct <= 66 && !st.phase1) {
            st.phase1 = true;
            tellNear(server, boss, 30, "[{\"text\":\"Громила втаптывает слизней в бой!\",\"color\":\"red\"}]");
            summonAdd(server, world, boss, "slime", 64, 4, 0, 0.22, 1.6, 4, 3);
            summonAdd(server, world, boss, "slime", 64, 4, 0, 0.22, 1.6, 4, 3);
        }
        if (pct <= 25 && !st.enraged) enrage(server, boss, st, 10, 0.34, 30, "[{\"text\":\"Громила в ярости!\",\"color\":\"red\"}]");
    }

    private static void skillBaron(MinecraftServer server, ServerWorld world, State st, LivingEntity boss, float pct) {
        st.ab++;
        st.ab2++;
        if (st.ab2 == 20) damageNear(server, boss, 5, skillDmg(st, 0.15), "eiv2:magic");
        if (st.ab2 >= 20) st.ab2 = 0;
        if (st.ab == 50) tellNear(server, boss, 30, "[{\"text\":\"Хозяйка Глубин взывает к бездне!\",\"color\":\"dark_purple\"}]");
        if (st.ab == 55) {
            damageNear(server, boss, 6, skillDmg(st, 0.5), "eiv2:magic");
            particleAt(server, boss, "soul", "1", "0.6 0.4 0.6 0.05 24");
        }
        if (st.ab >= 120) st.ab = 0;
        if (pct <= 66 && !st.phase1) {
            st.phase1 = true;
            tellNear(server, boss, 30, "[{\"text\":\"Хозяйка зовёт Теней под пирсом!\",\"color\":\"dark_purple\"}]");
            summonAdd(server, world, boss, "stray", 75, 6, 3, 0.36, 1.05, 9, 5);
            summonAdd(server, world, boss, "stray", 75, 6, 3, 0.36, 1.05, 9, 5);
        }
        if (pct <= 33 && !st.phase2) {
            st.phase2 = true;
            tellNear(server, boss, 30, "[{\"text\":\"Хозяйка зовёт Теней под пирсом!\",\"color\":\"dark_purple\"}]");
            summonAdd(server, world, boss, "stray", 75, 6, 3, 0.36, 1.05, 9, 5);
            summonAdd(server, world, boss, "stray", 75, 6, 3, 0.36, 1.05, 9, 5);
        }
        if (pct <= 25 && !st.enraged) enrage(server, boss, st, 15, 0.40, 30, "[{\"text\":\"Хозяйка в ярости!\",\"color\":\"red\"}]");
    }

    private static void skillRaid(MinecraftServer server, ServerWorld world, State st, LivingEntity boss, float pct) {
        st.ab++;
        if (st.ab == 85) tellNear(server, boss, 40, "[{\"text\":\"☄ Архаэль зовёт метеорит! Отойди!\",\"color\":\"light_purple\",\"bold\":true}]");
        if (st.ab == 90) { // метеорит по ближайшему игроку, удар через 40 тиков
            ServerPlayerEntity target = null;
            double best = 40.0 * 40.0;
            for (ServerPlayerEntity p : world.getPlayers(pl -> true)) {
                double dx = p.getX() - boss.getX(), dy = p.getY() - boss.getY(), dz = p.getZ() - boss.getZ();
                double d2 = dx * dx + dy * dy + dz * dz;
                if (d2 < best) { best = d2; target = p; }
            }
            if (target != null) st.meteors.add(new Meteor(target.getX(), target.getY(), target.getZ(), 40, boss.getUuid()));
        }
        if (st.ab == 140) {
            damageNear(server, boss, 8, skillDmg(st, 0.55), "eiv2:magic");
            particleAt(server, boss, "end_rod", "1", "0.8 0.4 0.8 0.1 30");
        }
        if (st.ab >= 180) st.ab = 0;
        if (pct <= 66 && st.shstage == 0) raidShield(server, world, st, boss, 1);
        if (pct <= 33 && st.shstage == 1) raidShield(server, world, st, boss, 2);
        if (st.shieldUp) {
            st.shieldCd--;
            if (st.shieldCd <= 0) {
                st.shieldCd = 20; // аддов всего 3 — проверяем раз в секунду, а не каждый тик по всем сущностям
                if (!raidAddNear(world, boss)) {
                    st.shieldUp = false;
                    boss.removeStatusEffect(StatusEffects.RESISTANCE);
                    tellNear(server, boss, 40, "[{\"text\":\"Щит Архаэля пал! Бей!\",\"color\":\"green\",\"bold\":true}]");
                }
            }
        }
        if (pct <= 20 && !st.enraged) enrage(server, boss, st, 10, 0.38, 40, "[{\"text\":\"Архаэль в ярости! Конец близок!\",\"color\":\"red\",\"bold\":true}]");
    }

    private static void raidShield(MinecraftServer server, ServerWorld world, State st, LivingEntity boss, int stage) {
        st.shstage = stage;
        st.shieldUp = true;
        boss.addStatusEffect(new StatusEffectInstance(StatusEffects.RESISTANCE, StatusEffectInstance.INFINITE, 5, false, false));
        tellNear(server, boss, 40, "[{\"text\":\"🛡 Архаэль прячется за щитом! Убей его капитанов!\",\"color\":\"light_purple\",\"bold\":true}]");
        for (int i = 0; i < 3; i++) {
            summonAdd(server, world, boss, "zombie_villager", 240, 9, 5, 0.25, 1.2, 10, 6, "e2_raid_add", "e2_elite");
        }
    }

    private static boolean raidAddNear(ServerWorld world, LivingEntity boss) {
        for (Entity e : world.iterateEntities()) {
            if (!e.getCommandTags().contains("e2_raid_add")) continue;
            double dx = e.getX() - boss.getX(), dy = e.getY() - boss.getY(), dz = e.getZ() - boss.getZ();
            if (dx * dx + dy * dy + dz * dz <= 35.0 * 35.0) return true;
        }
        return false;
    }

    private static void tickMeteors(MinecraftServer server, ServerWorld world, State st) {
        Iterator<Meteor> it = st.meteors.iterator();
        while (it.hasNext()) {
            Meteor m = it.next();
            m.ticks--;
            if (m.ticks > 0) continue;
            it.remove();
            if (world.getEntity(m.bossId) == null) continue;
            String x = fmt(m.x), y = fmt(m.y), z = fmt(m.z);
            dispatch(server, "execute positioned " + x + " " + y + " " + z + " as @a[distance=..3.5] run damage @s " + skillDmg(st, 0.75) + " eiv2:magic by @e[tag=e2_boss_raid,limit=1]");
            dispatch(server, "particle minecraft:explosion " + x + " " + fmt(m.y + 1) + " " + z + " 1 0.6 1 0.1 20");
            dispatch(server, "execute positioned " + x + " " + y + " " + z + " run playsound minecraft:entity.generic.explode master @a[distance=..40] ~ ~ ~");
        }
    }

    private static void skillStorm(MinecraftServer server, ServerWorld world, State st, LivingEntity boss, float pct) {
        st.ab++;
        if (st.ab == 45) tellNear(server, boss, 30, "[{\"text\":\"Владыка Штормов заряжает грозу!\",\"color\":\"aqua\"}]");
        if (st.ab == 50) {
            damageNear(server, boss, 7, skillDmg(st, 0.55), "eiv2:magic");
            particleAt(server, boss, "electric_spark", "1", "0.5 0.5 0.5 0.1 26");
            soundAt(server, boss, 30, "entity.lightning_bolt.thunder");
        }
        if (st.ab == 190) { // блинк к ближайшему игроку (как у Хранителя)
            String sel = selOf(boss);
            dispatch(server, "execute at " + sel + " run particle minecraft:portal ~ ~1 ~ 0.4 0.4 0.4 0.2 24");
            dispatch(server, "execute at " + sel + " as " + sel + " at @a[sort=nearest,limit=1,distance=..24] run tp @s ~ ~1 ~");
            dispatch(server, "execute at " + sel + " run particle minecraft:portal ~ ~1 ~ 0.4 0.4 0.4 0.2 24");
        }
        if (st.ab >= 240) st.ab = 0;
        if (pct <= 50 && !st.phase1) {
            st.phase1 = true;
            tellNear(server, boss, 30, "[{\"text\":\"Шторм зовёт мёрзлых скелетов!\",\"color\":\"aqua\"}]");
            boss.heal(boss.getMaxHealth() * 0.1f);
            summonAdd(server, world, boss, "stray", 56, 7, 1, 0.28, 1.0, 15, 6);
            summonAdd(server, world, boss, "stray", 56, 7, 1, 0.28, 1.0, 15, 6);
        }
        if (pct <= 25 && !st.enraged) enrage(server, boss, st, 14, 0.40, 30, "[{\"text\":\"Владыка Штормов в ярости!\",\"color\":\"aqua\"}]");
    }

    private static void skillColossus(MinecraftServer server, ServerWorld world, State st, LivingEntity boss, float pct) {
        st.ab++;
        if (st.ab == 55) tellNear(server, boss, 30, "[{\"text\":\"Морозный колосс топчет землю...\",\"color\":\"white\"}]");
        if (st.ab == 60) {
            damageNear(server, boss, 5, skillDmg(st, 0.75), "minecraft:mob_attack");
            particleAt(server, boss, "large_smoke", "0.5", "1.2 0.3 1.2 0.1 30");
            soundAt(server, boss, 30, "entity.ravager.roar");
        }
        if (st.ab == 150) {
            dispatch(server, "execute at " + selOf(boss) + " run effect give @a[distance=..8] minecraft:slowness 2 1 true");
            tellNear(server, boss, 30, "[{\"text\":\"Колосс ревёт! Мороз сковывает ноги!\",\"color\":\"white\"}]");
        }
        if (st.ab >= 200) st.ab = 0;
        if (pct <= 66 && !st.phase1) {
            st.phase1 = true;
            tellNear(server, boss, 30, "[{\"text\":\"Колосс зовёт костяных стражей!\",\"color\":\"white\"}]");
            summonAdd(server, world, boss, "skeleton", 50, 7, 1, 0.28, 1.0, 14, 6);
            summonAdd(server, world, boss, "skeleton", 50, 7, 1, 0.28, 1.0, 14, 6);
        }
        if (pct <= 25 && !st.enraged) enrage(server, boss, st, 18, 0.34, 30, "[{\"text\":\"Морозный колосс в ярости!\",\"color\":\"white\"}]");
    }

    private static void skillBrood(MinecraftServer server, ServerWorld world, State st, LivingEntity boss, float pct) {
        st.ab++;
        st.ab2++;
        if (st.ab2 == 25) damageNear(server, boss, 5, skillDmg(st, 0.12), "eiv2:magic");
        if (st.ab2 >= 25) st.ab2 = 0;
        if (st.ab == 50) tellNear(server, boss, 30, "[{\"text\":\"Матерь Панцирей взывает к глубине!\",\"color\":\"dark_purple\"}]");
        if (st.ab == 55) {
            damageNear(server, boss, 6, skillDmg(st, 0.55), "eiv2:magic");
            particleAt(server, boss, "soul", "1", "0.6 0.4 0.6 0.05 24");
            soundAt(server, boss, 30, "entity.shulker.shoot");
        }
        if (st.ab >= 120) st.ab = 0;
        if (pct <= 66 && !st.phase1) {
            st.phase1 = true;
            tellNear(server, boss, 30, "[{\"text\":\"Матерь зовёт болотных мертвецов!\",\"color\":\"dark_green\"}]");
            summonAdd(server, world, boss, "bogged", 62, 8, 1, 0.26, 1.0, 17, 7);
            summonAdd(server, world, boss, "bogged", 62, 8, 1, 0.26, 1.0, 17, 7);
        }
        if (pct <= 33 && !st.phase2) {
            st.phase2 = true;
            tellNear(server, boss, 30, "[{\"text\":\"Матерь зовёт болотных мертвецов!\",\"color\":\"dark_green\"}]");
            summonAdd(server, world, boss, "bogged", 62, 8, 1, 0.26, 1.0, 17, 7);
            summonAdd(server, world, boss, "bogged", 62, 8, 1, 0.26, 1.0, 17, 7);
        }
        if (pct <= 25 && !st.enraged) enrage(server, boss, st, 11, 0.30, 30, "[{\"text\":\"Матерь Панцирей в ярости!\",\"color\":\"dark_purple\"}]");
    }

    private static void skillNight(MinecraftServer server, ServerWorld world, State st, LivingEntity boss, float pct) {
        st.ab++;
        if (st.ab == 30) { // пикирование к ближайшему игроку
            String sel = selOf(boss);
            dispatch(server, "execute at " + sel + " as " + sel + " at @a[sort=nearest,limit=1,distance=..24] run tp @s ~ ~2 ~");
        }
        if (st.ab == 40) tellNear(server, boss, 30, "[{\"text\":\"Повелитель Ночи визжит! Отойди от тени!\",\"color\":\"dark_red\"}]");
        if (st.ab == 45) {
            damageNear(server, boss, 5, skillDmg(st, 0.6), "minecraft:mob_attack");
            particleAt(server, boss, "sweep_attack", "1", "0.5 0.3 0.5 0.1 20");
            soundAt(server, boss, 30, "entity.phantom.swoop");
        }
        if (st.ab >= 200) st.ab = 0;
        if (pct <= 66 && !st.phase1) {
            st.phase1 = true;
            tellNear(server, boss, 30, "[{\"text\":\"Ночь зовёт дорожных пауков!\",\"color\":\"dark_red\"}]");
            summonAdd(server, world, boss, "spider", 40, 6, 0, 0.38, 1.0, 13, 5);
            summonAdd(server, world, boss, "spider", 40, 6, 0, 0.38, 1.0, 13, 5);
        }
        if (pct <= 25 && !st.enraged) enrage(server, boss, st, 20, 0.44, 30, "[{\"text\":\"Повелитель Ночи в ярости!\",\"color\":\"dark_red\"}]");
    }

    private static void skillAbyss(MinecraftServer server, ServerWorld world, State st, LivingEntity boss, float pct) {
        st.ab++;
        st.ab2++;
        if (st.ab2 == 30) damageNear(server, boss, 6, skillDmg(st, 0.13), "eiv2:magic");
        if (st.ab2 >= 30) st.ab2 = 0;
        if (st.ab == 80) tellNear(server, boss, 40, "[{\"text\":\"☄ Сердце Бездны заряжает взрывы! Отойди!\",\"color\":\"light_purple\",\"bold\":true}]");
        if (st.ab == 85 || st.ab == 95 || st.ab == 105) {
            damageNear(server, boss, 6, skillDmg(st, 0.5), "eiv2:magic");
            particleAt(server, boss, "explosion", "1", "0.8 0.5 0.8 0.1 18");
            soundAt(server, boss, 40, "entity.generic.explode");
        }
        if (st.ab >= 170) st.ab = 0;
        if (pct <= 66 && !st.phase1) {
            st.phase1 = true;
            tellNear(server, boss, 40, "[{\"text\":\"☠ Сердце Бездны зовёт Стражей Бездны!\",\"color\":\"light_purple\",\"bold\":true}]");
            boss.heal(boss.getMaxHealth() * 0.08f);
            summonAdd(server, world, boss, "guardian", 160, 9, 5, 0.26, 1.25, 35, 8);
            summonAdd(server, world, boss, "guardian", 160, 9, 5, 0.26, 1.25, 35, 8);
        }
        if (pct <= 33 && !st.phase2) {
            st.phase2 = true;
            tellNear(server, boss, 40, "[{\"text\":\"☠ Теневые палачи выходят из Бездны!\",\"color\":\"light_purple\",\"bold\":true}]");
            summonAdd(server, world, boss, "enderman", 150, 9, 3, 0.34, 1.15, 34, 8);
            summonAdd(server, world, boss, "enderman", 150, 9, 3, 0.34, 1.15, 34, 8);
        }
        if (pct <= 20 && !st.enraged) enrage(server, boss, st, 18, 0.36, 40, "[{\"text\":\"☠ СЕРДЦЕ БЕЗДНЫ В ЯРОСТИ! КОНЕЦ БЛИЗОК!\",\"color\":\"light_purple\",\"bold\":true}]");
    }

    private static void enrage(MinecraftServer server, LivingEntity boss, State st, double pd, double spd, int radius, String json) {
        st.enraged = true;
        double enragedDmg = CombatManager.mobDamage(st.def.pd, st.def.lvl) * 1.3; // v113: legacy-цифры enrage были ниже базового eff и ослабляли босса
        if (EventManager.bloodMoonActive()) enragedDmg *= 1.4;
        setAttr(boss, EntityAttributes.ATTACK_DAMAGE, Math.max(pd, enragedDmg));
        setAttr(boss, EntityAttributes.MOVEMENT_SPEED, spd);
        tellNear(server, boss, radius, json);
    }

    // ---------- диагностика/команды ----------

    public static String forceSpawn(MinecraftServer server, ServerWorld world, String key) {
        for (State st : STATES) {
            if (!st.def.key.equals(key)) continue;
            if (resolve(world, st) != null) return key + " already alive";
            resetAlive(st);
            st.respawnTimer = 0;
            spawnBoss(server, world, st);
            return key + " spawned=" + (st.id != null);
        }
        return "unknown boss " + key + " (mage/hybrid/phys/baron/raid/storm/colossus/broodmother/nightlord/abyss)";
    }

    public static String statusLine() {
        StringBuilder sb = new StringBuilder();
        for (State st : STATES) {
            if (sb.length() > 0) sb.append(" ");
            sb.append(st.def.key).append("=").append(st.alive ? "alive" : "timer:" + st.respawnTimer);
        }
        return sb.toString();
    }

    // ---------- утилиты ----------

    private static void setAttr(LivingEntity living, RegistryEntry<EntityAttribute> attr, double value) {
        var inst = living.getAttributeInstance(attr);
        if (inst != null) inst.setBaseValue(value);
    }

    private static void dispatch(MinecraftServer server, String command) {
        Eiv2Spawn.runSilent(server, command);
    }

    /** Селектор босса по уникальному тегу e2_boss_<key> (@e[uuid=] молча не матчился). */
    private static String selOf(LivingEntity boss) {
        for (String t : boss.getCommandTags()) {
            if (t.startsWith("e2_boss_")) return "@e[tag=" + t + ",limit=1]";
        }
        return "@e[uuid=" + boss.getUuid() + "]";
    }

    private static void tellNear(MinecraftServer server, LivingEntity boss, int radius, String jsonArray) {
        dispatch(server, "execute at " + selOf(boss) + " run tellraw @a[distance=.." + radius + "] " + jsonArray);
    }

    /** v112: урон скиллов босса от его pd/уровня по таблице v111 (раньше — захардкоженные цифры датапака: Хранитель бил по 6). */
    private static int skillDmg(State st, double ratio) {
        double dmg = CombatManager.mobDamage(st.def.pd, st.def.lvl) * ratio;
        if (EventManager.bloodMoonActive()) dmg *= 1.4;
        return Math.max(1, (int) Math.round(dmg));
    }

    private static void damageNear(MinecraftServer server, LivingEntity boss, int radius, int amount, String damageType) {
        dispatch(server, "execute at " + selOf(boss) + " as @a[distance=.." + radius + "] at @s run damage @s " + amount + " " + damageType + " by " + selOf(boss));
    }

    private static void particleAt(MinecraftServer server, LivingEntity boss, String particle, String yOff, String rest) {
        dispatch(server, "execute at " + selOf(boss) + " run particle minecraft:" + particle + " ~ ~" + yOff + " ~ " + rest);
    }

    private static void soundAt(MinecraftServer server, LivingEntity boss, int radius, String sound) {
        dispatch(server, "execute at " + selOf(boss) + " run playsound minecraft:" + sound + " master @a[distance=.." + radius + "] ~ ~ ~");
    }

    private static double nearestDist(ServerWorld world, double x, double y, double z) {
        double best = Double.MAX_VALUE;
        for (ServerPlayerEntity p : world.getPlayers(pl -> true)) {
            double dx = p.getX() - x, dy = p.getY() - y, dz = p.getZ() - z;
            double d = Math.sqrt(dx * dx + dy * dy + dz * dz);
            if (d < best) best = d;
        }
        return best;
    }

    private static int score(ServerPlayerEntity p, String objective) {
        try {
            var board = p.getServer().getScoreboard();
            var obj = board.getNullableObjective(objective);
            if (obj == null) return 0;
            var s = board.getScore(p, obj);
            return s == null ? 0 : s.getScore();
        } catch (Throwable ignored) {
            return 0;
        }
    }

    private static String fmt(double v) {
        return String.format(Locale.US, "%.2f", v);
    }
}
