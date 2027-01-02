package eiv2.spawn;

import net.minecraft.entity.attribute.EntityAttributes;
import net.minecraft.item.ItemStack;
import net.minecraft.nbt.NbtCompound;
import net.minecraft.particle.ParticleTypes;
import net.minecraft.scoreboard.ScoreHolder;
import net.minecraft.server.MinecraftServer;
import net.minecraft.server.network.ServerPlayerEntity;
import net.minecraft.registry.Registries;
import net.minecraft.text.Text;
import net.minecraft.util.Formatting;
import net.minecraft.util.Identifier;

import java.util.HashMap;
import java.util.Map;
import java.util.UUID;

/**
 * v73 (этап 2 миграции): системы игрока в моде вместо датапака —
 * пересчёт брони/оружия из custom_data (бывш. player/gear_stats, 1 раз/сек),
 * макс. HP = 20 + (lvl-1)*3 + ghp (player/sethp), уровни (player/levelup_check,
 * полный хил + звук + частицы), пининг еды (player/regen_food), attack_speed=1024.
 * Сами числа по-прежнему лежат в скорбордах e2_* (датапак и HUD их читают),
 * а опыт/деньги начисляют функции датапака (gain_xp/reward/квесты) — мод только
 * обрабатывает повышение уровня при e2_xp >= e2_need.
 */
public class PlayerStats {
    private static int tick = 0;
    private static final Map<UUID, Integer> LAST_MAX = new HashMap<>(); // v103: диагностика смены макс. HP от брони

    public static int getScore(MinecraftServer server, ServerPlayerEntity p, String objective) {
        try {
            var sb = server.getScoreboard();
            var obj = sb.getNullableObjective(objective);
            if (obj == null) return 0;
            var s = sb.getScore(ScoreHolder.fromName(p.getName().getString()), obj);
            return s == null ? 0 : s.getScore();
        } catch (Throwable ignored) {
            return 0;
        }
    }

    public static void setScore(MinecraftServer server, ServerPlayerEntity p, String objective, int value) {
        try {
            var sb = server.getScoreboard();
            var obj = sb.getNullableObjective(objective);
            if (obj == null) return;
            sb.getOrCreateScore(ScoreHolder.fromName(p.getName().getString()), obj).setScore(value);
        } catch (Throwable ignored) {
        }
    }

    public static void onServerTick(MinecraftServer server) {
        tick++;
        boolean statsTick = tick % 20 == 0;
        for (ServerPlayerEntity p : server.getPlayerManager().getPlayerList()) {
            if (!p.isAlive()) continue;
            // еда всегда полная (бывш. player/regen_food)
            var hm = p.getHungerManager();
            if (hm.getFoodLevel() < 20) hm.setFoodLevel(20);
            // v89: насыщение каждый тик НЕ пиним: при saturation=20 ванильный реген сытости добавлял
            // ещё ~+1 HP/0.8с поверх пассивных 5%/с — суммарный хил перекрывал урон слабых мобов
            levelUpCheck(server, p);
            if (statsTick) recomputeGear(server, p);
        }
    }

    /** Повышение уровня: как datapack player/levelup_check (полный хил до нового макс. HP). */
    private static void levelUpCheck(MinecraftServer server, ServerPlayerEntity p) {
        int lvl = getScore(server, p, "e2_lvl");
        if (lvl < 1) return;
        int xp = getScore(server, p, "e2_xp");
        int need = getScore(server, p, "e2_need");
        while (lvl < 10 && need > 0 && xp >= need) {
            xp -= need;
            lvl++;
            need = switch (lvl) {
                case 2 -> 300;
                case 3 -> 600;
                case 4 -> 1000;
                case 5 -> 1050;
                case 6 -> 1300;
                case 7 -> 1600;
                case 8 -> 2000;
                case 9 -> 2500;
                default -> 2000000000;
            };
            int ghp = getScore(server, p, "e2_ghp");
            int maxhp = 20 + (lvl - 1) * 3 + ghp;
            var attr = p.getAttributeInstance(EntityAttributes.MAX_HEALTH);
            if (attr != null) attr.setBaseValue(maxhp);
            p.setHealth(maxhp);
            setScore(server, p, "e2_xp", xp);
            setScore(server, p, "e2_lvl", lvl);
            setScore(server, p, "e2_need", need);
            p.sendMessage(Text.literal("⬆ Новый уровень: ").formatted(Formatting.GOLD)
                    .append(Text.literal(String.valueOf(lvl)).formatted(Formatting.GOLD, Formatting.BOLD)), false);
            // в yarn 1.21.4 поля PLAYER_LEVELUP у SoundEvents нет — берём из реестра по id
            Registries.SOUND_EVENT.getOptionalValue(Identifier.of("minecraft", "entity.player.levelup"))
                    .ifPresent(ev -> p.playSound(ev, 0.6f, 1.0f));
            p.getServerWorld().spawnParticles(ParticleTypes.HAPPY_VILLAGER,
                    p.getX(), p.getY() + 1, p.getZ(), 24, 0.5, 0.5, 0.5, 0.1);
        }
    }

    /** Броня (e2_marm/e2_gres/e2_ghp), оружие в руке (e2_w*), макс. HP — как gear_stats + tick20. */
    private static void recomputeGear(MinecraftServer server, ServerPlayerEntity p) {
        int lvl = getScore(server, p, "e2_lvl");
        if (lvl < 1) return; // игрок ещё не инициализирован датапаком
        var inv = p.getInventory();
        int marm = 0, res = 0, ghp = 0;
        for (int i = 0; i < 4; i++) {
            NbtCompound cd = Sharpen.customData(inv.getArmorStack(i));
            marm += cd.getInt("e2_marm");
            res += cd.getInt("e2_res");
            ghp += cd.getInt("e2_hp");
        }
        NbtCompound offCd = Sharpen.customData(p.getOffHandStack());
        marm += offCd.getInt("e2_marm");
        res += offCd.getInt("e2_res");
        ghp += offCd.getInt("e2_hp");
        setScore(server, p, "e2_marm", marm);
        setScore(server, p, "e2_gres", res);
        setScore(server, p, "e2_ghp", ghp);

        NbtCompound w = Sharpen.customData(p.getMainHandStack());
        int dp = w.getInt("e2_dp"), dm = w.getInt("e2_dm"), vamp = w.getInt("e2_vamp");
        setScore(server, p, "e2_wdp", dp);
        setScore(server, p, "e2_wdm", dm);
        setScore(server, p, "e2_wvamp", vamp);
        setScore(server, p, "e2_wcrit", w.getInt("e2_crit"));
        setScore(server, p, "e2_wtag", w.getInt("e2_tag"));
        setScore(server, p, "e2_heal100", (dp + dm) * vamp / 10);

        int mhpdisp = 20 + (lvl - 1) * 3 + ghp;
        Integer prevMax = LAST_MAX.get(p.getUuid()); // v103: видно в логе, видит ли пересчёт надетую броню
        if (prevMax == null || prevMax != mhpdisp) {
            LAST_MAX.put(p.getUuid(), mhpdisp);
            StringBuilder sb = new StringBuilder();
            for (int i = 0; i < 4; i++) {
                var st = inv.getArmorStack(i);
                sb.append(st.isEmpty() ? "-" : Registries.ITEM.getId(st.getItem()).getPath()).append(",");
            }
            Eiv2Spawn.LOGGER.info("EIV2Spawn: gear maxHp {} -> {} ghp={} armor=[{}] player={}",
                    prevMax, mhpdisp, ghp, sb, p.getName().getString());
        }
        setScore(server, p, "e2_mhpdisp", mhpdisp);
        setScore(server, p, "e2_mhpd", mhpdisp * 10); // v79: HUD ждёт десятые HP (как e2_hpd)
        setScore(server, p, "e2_hpd", Math.round(p.getHealth() * 10f)); // v79: раньше ставил только датапак hud_side
        setScore(server, p, "e2_mhp10", mhpdisp * 10);
        var maxAttr = p.getAttributeInstance(EntityAttributes.MAX_HEALTH);
        if (maxAttr != null) maxAttr.setBaseValue(mhpdisp);
        var spdAttr = p.getAttributeInstance(EntityAttributes.ATTACK_SPEED);
        if (spdAttr != null) spdAttr.setBaseValue(1024);
        if (p.getHealth() > mhpdisp) p.setHealth(mhpdisp); // clamp_over
    }
}
