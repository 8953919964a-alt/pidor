package eiv2.spawn;

import net.minecraft.client.MinecraftClient;
import net.minecraft.client.gui.DrawContext;
import net.minecraft.client.render.RenderTickCounter;
import net.minecraft.component.DataComponentTypes;
import net.minecraft.component.type.NbtComponent;
import net.minecraft.client.gui.screen.ingame.InventoryScreen;
import net.minecraft.item.ItemStack;
import net.minecraft.scoreboard.ScoreHolder;

/**
 * Кастомный HUD в стиле Azerus RPG: крупный блок HP/XP/уровня прямо над хотбаром слева,
 * трекер текущего задания справа сверху, индикатор дэша справа над хотбаром.
 * Рисуется всегда — в том числе при открытом инвентаре.
 * Данные — скорборды датапака (e2_hpd/e2_mhpd в десятых HP, e2_lvl, e2_xp/e2_need,
 * e2_money, e2_qstage/e2_qprog/e2_qneed) + счёт предметов в инвентаре для стадий 21/7.
 * Старый actionbar/sidebar HUD датапака больше не используется.
 */
public class AzerusHud {
    private static final int COL_BG = 0xB8101418;
    private static final int COL_BG_SOLID = 0xFF101418; // тот же цвет, полностью непрозрачный — для перекраски хотбара/инвентаря
    private static final int COL_SLOT = 0xFF18202A; // лунки слотов на тёмной панели
    private static final int COL_BORDER = 0xFF46566B;
    private static final int COL_GOLD = 0xFFFFD75E;
    private static final int COL_WHITE = 0xFFFFFFFF;
    private static final int COL_GRAY = 0xFFB9C2CE;
    private static final int COL_GREEN = 0xFF63E06B;
    private static final int COL_RED = 0xFFE5483C;
    private static final int COL_XP = 0xFF59D867;
    private static final int COL_TRACK = 0xFF3D9BFF;

    static int score(MinecraftClient client, String objective) { // v73: переиспользуется журналом квестов
        // v65: в сингле читаем СЕРВЕРНЫЙ скорборд напрямую — клиентская копия dummy-объективов
        // может не синхронизироваться, и трекер навсегда оставался на stage 0 («Возьми первое задание»)
        try {
            var server = client.getServer();
            if (server != null && client.player != null) {
                var sboard = server.getScoreboard();
                var sobj = sboard.getNullableObjective(objective);
                if (sobj != null) {
                    var ss = sboard.getScore(ScoreHolder.fromName(client.player.getName().getString()), sobj);
                    if (ss != null) return ss.getScore();
                }
            }
        } catch (Throwable ignored) {
        }
        try {
            var board = client.world.getScoreboard();
            var obj = board.getNullableObjective(objective);
            if (obj == null) return 0;
            var s = board.getScore(client.player, obj);
            return s == null ? 0 : s.getScore();
        } catch (Throwable ex) {
            return 0;
        }
    }

    static int countItem(MinecraftClient client, String iid) { // v73: журнал квестов
        int n = 0;
        var inv = client.player.getInventory();
        for (int i = 0; i < 36; i++) {
            ItemStack s = inv.getStack(i);
            if (s.isEmpty()) continue;
            NbtComponent c = s.getOrDefault(DataComponentTypes.CUSTOM_DATA, NbtComponent.DEFAULT);
            if (c != null && iid.equals(c.copyNbt().getString("e2_item"))) n += s.getCount();
        }
        return n;
    }

    private static void panel(DrawContext ctx, int x, int y, int w, int h) {
        ctx.fill(x - 1, y - 1, x + w + 1, y + h + 1, COL_BORDER);
        ctx.fill(x, y, x + w, y + h, COL_BG_SOLID); // v93: непрозрачно — иначе ванильные иконки брони просвечивают сквозь панель
    }

    private static void bar(DrawContext ctx, int x, int y, int w, int h, float frac, int color) {
        frac = Math.max(0f, Math.min(1f, frac));
        ctx.fill(x, y, x + w, y + h, 0x73000000);
        int fw = Math.round(w * frac);
        if (fw > 0) {
            ctx.fill(x, y, x + fw, y + h, color);
            ctx.fill(x, y, x + fw, y + Math.max(1, h / 2), 0x2EFFFFFF);
        }
    }

    private static void text(DrawContext ctx, MinecraftClient c, String s, int x, int y, int color) {
        ctx.drawText(c.textRenderer, s, x, y, color, true);
    }

    private static void textRight(DrawContext ctx, MinecraftClient c, String s, int rightX, int y, int color) {
        ctx.drawText(c.textRenderer, s, rightX - c.textRenderer.getWidth(s), y, color, true);
    }

    public static void render(DrawContext ctx, RenderTickCounter tick) {
        MinecraftClient client = MinecraftClient.getInstance();
        if (client.player == null || client.world == null) return;
        if (client.player.isSpectator()) return;
        // НЕ прячем при открытом инвентаре: худ виден всегда

        int sw = ctx.getScaledWindowWidth();
        int sh = ctx.getScaledWindowHeight();

        // v85: кровавая луна — красная тонировка мира и баннер; набег — счётчик сверху
        boolean bmOn = score(client, "e2_bloodmoon") == 1;
        if (bmOn) {
            ctx.fill(0, 0, sw, sh, 0x26FF1A1A);
            String bm = "КРОВАВАЯ ЛУНА — твари сильнее, награды x2";
            int bw2 = client.textRenderer.getWidth(bm) + 16;
            panel(ctx, sw / 2 - bw2 / 2, 6, bw2, 18);
            text(ctx, client, bm, sw / 2 - bw2 / 2 + 8, 11, 0xFFFF6B5E);
        }
        if (score(client, "e2_raid") == 1) {
            String rd = "НАБЕГ НА ГОРОД: осталось тварей: " + score(client, "e2_raidleft");
            int bw2 = client.textRenderer.getWidth(rd) + 16;
            panel(ctx, sw / 2 - bw2 / 2, bmOn ? 28 : 6, bw2, 18);
            text(ctx, client, rd, sw / 2 - bw2 / 2 + 8, (bmOn ? 28 : 6) + 5, COL_GOLD);
        }

        // --- центральная панель: статы + хотбар одним блоком до нижнего края экрана.
        // При открытом инвентаре эту панель рисует InventoryScreenMixin поверх окна (см. ниже). ---
        if (!(client.currentScreen instanceof InventoryScreen)) {
            int bw = 236, bh = 58;
            int bx = sw / 2 - bw / 2, by = sh - 26 - bh;
            drawMainPanel(ctx, client, bx, by, bw, bh, true, sw, sh);
        }

        // --- правый верхний трекер задания ---
        drawQuestTracker(ctx, client, sw);

        // --- индикатор дэша (справа, над хотбаром) ---
        long age = client.player.age;
        long left = 40 - (age - Eiv2SpawnClient.lastDashClientTick);
        boolean ready = left <= 0;
        int dw = 112, dh = 20;
        int dx = sw - dw - 10, dy = sh - dh - 10; // v71: правый нижний угол, отступ 10px от краёв
        panel(ctx, dx, dy, dw, dh);
        text(ctx, client, "ДЭШ [F]", dx + 8, dy + 6, ready ? COL_WHITE : COL_GRAY);
        bar(ctx, dx + 58, dy + 7, dw - 66, 6, ready ? 1f : 1f - left / 40f, ready ? COL_TRACK : 0xFF5A6B80);
    }

    /**
     * Главная панель по центру: значок уровня + HP/XP/монеты.
     * withHotbar=true — панель тянется вниз и включает хотбар тем же цветом (один блок).
     * Вызывается также из InventoryScreenMixin при открытом инвентаре (withHotbar=false, панель под окном).
     */
    public static void drawMainPanel(DrawContext ctx, MinecraftClient client, int bx, int by, int bw, int bh, boolean withHotbar, int sw, int sh) {
        int lvl = score(client, "e2_lvl");
        // v81: HP берём из РЕАЛЬНЫХ атрибутов игрока, а не скоров e2_hpd/e2_mhpd —
        // оставшийся в мире старый датапак перезаписывал их в целых единицах (0/2 на экране)
        float hpFrac;
        String hpText;
        if (client.player != null && client.player.getMaxHealth() > 0) {
            hpFrac = client.player.getHealth() / client.player.getMaxHealth();
            hpText = fmtTenths(Math.round(client.player.getHealth() * 10f)) + " / " + fmtTenths(Math.round(client.player.getMaxHealth() * 10f));
        } else {
            hpFrac = 0f;
            hpText = "0 / 0";
        }
        int xp = score(client, "e2_xp");
        int need = score(client, "e2_need");
        if (need <= 0 && lvl >= 1 && lvl <= 9) {
            need = new int[]{0, 120, 300, 600, 1000, 1050, 1300, 1600, 2000, 2500}[lvl];
        }
        float xpFrac = need > 0 ? xp / (float) need : 0f;
        int money = score(client, "e2_money");

        if (withHotbar) {
            // единая рама: от верхней границы статов до нижнего края экрана (хотбар внутри)
            ctx.fill(bx - 1, by - 1, bx + bw + 1, sh, COL_BORDER);
            ctx.fill(bx, by, bx + bw, sh, COL_BG_SOLID); // v93: непрозрачно (см. panel)
        } else {
            panel(ctx, bx, by, bw, bh);
        }
        // значок уровня
        ctx.fill(bx + 6, by + 6, bx + 46, by + 46, 0xFF2A3547);
        ctx.fill(bx + 6, by + 6, bx + 46, by + 7, COL_GOLD);
        ctx.fill(bx + 6, by + 45, bx + 46, by + 46, COL_GOLD);
        ctx.fill(bx + 6, by + 6, bx + 7, by + 46, COL_GOLD);
        ctx.fill(bx + 45, by + 6, bx + 46, by + 46, COL_GOLD);
        String lvlStr = String.valueOf(Math.max(1, lvl));
        text(ctx, client, lvlStr, bx + 26 - client.textRenderer.getWidth(lvlStr) / 2, by + 17, COL_GOLD);
        text(ctx, client, "УР.", bx + 26 - client.textRenderer.getWidth("УР.") / 2, by + 32, COL_GRAY);

        int barX = bx + 56, barW = bw - 68;
        text(ctx, client, "❤", barX, by + 9, COL_RED);
        bar(ctx, barX + 13, by + 7, barW - 13, 11, hpFrac, COL_RED);
        textRight(ctx, client, hpText, bx + bw - 8, by + 9, COL_WHITE);
        text(ctx, client, "XP", barX, by + 27, COL_XP);
        bar(ctx, barX + 13, by + 25, barW - 13, 7, xpFrac, COL_XP);
        String xpText = need > 0 ? xp + " / " + need : "XP " + xp;
        textRight(ctx, client, xpText, bx + bw - 8, by + 24, COL_GRAY);
        text(ctx, client, "⛃ " + money, barX, by + 42, COL_GOLD);

        if (withHotbar) drawHotbarSection(ctx, client, bx, bw, by + bh, sw, sh);
    }

    /** Хотбар внутри общей панели: лунки слотов тем же цветом, предметы перерисовываем поверх заливки. */
    private static void drawHotbarSection(DrawContext ctx, MinecraftClient client, int bx, int bw, int statsBottom, int sw, int sh) {
        int hx = sw / 2 - 91, hy = sh - 22;
        // разделитель между статами и хотбаром
        ctx.fill(bx, statsBottom, bx + bw, statsBottom + 1, COL_BORDER);
        var inv = client.player.getInventory();
        for (int i = 0; i < 9; i++) {
            int sx = hx + i * 20;
            ctx.fill(sx, hy, sx + 20, hy + 22, COL_BG_SOLID);
            ctx.fill(sx + 1, hy + 1, sx + 19, hy + 21, COL_SLOT);
        }
        for (int i = 0; i < 9; i++) {
            ItemStack st = inv.getStack(i);
            if (st.isEmpty()) continue;
            int ix = hx + 3 + i * 20, iy = hy + 3;
            ctx.drawItem(st, ix, iy);
            ctx.drawStackOverlay(client.textRenderer, st, ix, iy);
        }
        // рамка выбранного слота
        int sx = hx - 1 + inv.selectedSlot * 20, sy = hy - 1;
        ctx.fill(sx, sy, sx + 24, sy + 1, COL_GOLD);
        ctx.fill(sx, sy + 21, sx + 24, sy + 22, COL_GOLD);
        ctx.fill(sx, sy, sx + 1, sy + 22, COL_GOLD);
        ctx.fill(sx + 23, sy, sx + 24, sy + 22, COL_GOLD);
    }

    private static String fmtTenths(int tenths) {
        int whole = tenths / 10;
        int frac = Math.abs(tenths % 10);
        return frac == 0 ? String.valueOf(whole) : whole + "." + frac;
    }

    private static void drawQuestTracker(DrawContext ctx, MinecraftClient client, int sw) {
        int stage = score(client, "e2_qstage");
        int intro = score(client, "e2_intro");
        int qprog = score(client, "e2_qprog");
        int qneed = score(client, "e2_qneed");

        String title;
        String[] desc;
        int cur = -1, need = -1;
        boolean done = false;
        double[] target = null; // v84: компас на HUD — {x,z} текущей цели

        if (intro == 1) {
            // v84: вводная сказка Млады идёт раньше цепочки Старейшины
            title = "Сказительница Млада";
            desc = new String[]{"Поговори с Младой в доме", "у площади — она расскажет о мире"};
            target = new double[]{1005, 168};
        } else switch (stage) {
            case 0 -> {
                title = "Старейшина Ульрик";
                desc = new String[]{"Возьми первое задание", "на площади: 988 70 178"};
                target = new double[]{988, 178};
            }
            case 1 -> {
                title = "Первые мобы";
                desc = new String[]{"Убей обычных тварей за городом", "(белые имена у воды и полей)"};
                cur = qprog; need = qneed;
                target = nearestPack(client, pt -> !pt.elite && pt.typeId <= 17);
            }
            case 2 -> {
                title = "Первые мобы";
                desc = new String[]{"Задание готово — вернись", "к Старейшине за следующим"};
                done = true;
                target = new double[]{988, 178};
            }
            case 21 -> {
                title = "Руки из озера";
                desc = new String[]{"Собери 8 Цветков залива", "(красные маки у города и берега)"};
                cur = countItem(client, "bay_flower"); need = 8;
                target = nearestPack(client, pt -> pt.typeId == 3);
            }
            case 3 -> {
                title = "Слабые элитки";
                desc = new String[]{"Убей Портового надзирателя", "или Стража маяка (ур. 3)"};
                cur = qprog; need = qneed;
                target = nearestPack(client, pt -> pt.elite && (pt.typeId == 7 || pt.typeId == 8));
            }
            case 4 -> {
                title = "Хранитель Маяка";
                desc = new String[]{"Босс ур. 3 на северной арене", "у воды. Иди с вещами Слабых элиток"};
                cur = qprog; need = qneed;
                target = new double[]{991, 48};
            }
            case 5 -> {
                title = "Боссы четвёртого ранга";
                desc = new String[]{"Страж Карьера · Громила Залива", "· Хозяйка Глубин"};
                cur = qprog; need = qneed;
                target = nearestOf(client, new double[][]{{914, 71}, {1070, 94}, {1040, 283}});
            }
            case 6 -> {
                title = "Левиафан-молодняк";
                desc = new String[]{"Крутая элитка ур. 4 стережет", "южные перевалы"};
                cur = qprog; need = qneed;
                target = nearestPack(client, pt -> pt.typeId == 11);
            }
            case 7 -> {
                title = "Врата в Бездну";
                desc = new String[]{"Собери 3 Осколка врат", "с боссов и сильных элиток"};
                cur = countItem(client, "shard"); need = 3;
            }
            case 8 -> {
                title = "Новая граница";
                desc = new String[]{"Возьми задание у Старейшины", "на площади: 988 70 178"};
                target = new double[]{988, 178};
            }
            case 9 -> {
                title = "Новая граница";
                desc = new String[]{"Убей обычных тварей границы", "(белые имена за кольцом дорог)"};
                cur = qprog; need = qneed;
                target = nearestPack(client, pt -> !pt.elite && pt.typeId >= 12);
            }
            case 10 -> {
                title = "Элитки границы";
                desc = new String[]{"Убей 2 красные элитки границы:", "Вождь · Жрец · Матерь · Палач · Страж"};
                cur = qprog; need = qneed;
                target = nearestPack(client, pt -> pt.elite && pt.typeId >= 31);
            }
            case 11 -> {
                title = "Боссы границы";
                desc = new String[]{"Владыка Штормов · Колосс · Матерь", "· Повелитель Ночи (любые 3)"};
                cur = qprog; need = qneed;
                target = nearestOf(client, new double[][]{{1330, 90}, {960, 480}, {990, -300}, {660, 120}});
            }
            case 12 -> {
                title = "Сердце Бездны";
                desc = new String[]{"Эйвара свободна. Сердце ждёт", "на дальнем юго-востоке: 1340 -300"};
                target = new double[]{1340, -300};
            }
            default -> {
                title = "Эйвара II";
                desc = new String[]{"Свободная игра"};
            }
        }

        if (cur >= 0 && need > 0 && cur >= need) done = true;

        int w = 236;
        int x = sw - w - 10, y = 10;
        int lines = 2 + desc.length + (cur >= 0 ? 2 : 0) + (done ? 1 : 0);
        int h = 8 + lines * 13 + 8;
        panel(ctx, x, y, w, h);
        int tx = x + 10, ty = y + 8;
        text(ctx, client, "✦ ЗАДАНИЕ", tx, ty, COL_GOLD);
        ty += 13;
        int titleY = ty;
        text(ctx, client, title, tx, ty, COL_WHITE);
        // v84: компас-стрелка к текущей цели + дистанция в метрах
        if (target != null && client.player != null) {
            double dx = target[0] - client.player.getX(), dz = target[1] - client.player.getZ();
            double dist = Math.hypot(dx, dz);
            double yawT = Math.toDegrees(Math.atan2(-dx, dz));
            double rel = yawT - client.player.getYaw();
            rel = ((rel + 540.0) % 360.0) - 180.0;
            int cx = x + w - 24, cy = titleY + 4;
            ctx.getMatrices().push();
            ctx.getMatrices().translate((float) cx, (float) cy, 0f);
            ctx.getMatrices().multiply(new org.joml.Quaternionf().rotationZ((float) Math.toRadians(rel)));
            ctx.drawText(client.textRenderer, "▲", -4, -4, COL_GOLD, false);
            ctx.getMatrices().pop();
            String dstr = "· " + (int) Math.round(dist) + " м";
            text(ctx, client, dstr, x + w - 24 - client.textRenderer.getWidth(dstr) - 14, titleY, COL_GRAY);
        }
        ty += 13;
        for (String d : desc) {
            text(ctx, client, d, tx, ty, COL_GRAY);
            ty += 13;
        }
        if (cur >= 0 && need > 0) {
            bar(ctx, tx, ty + 1, w - 20, 8, cur / (float) need, done ? COL_GREEN : COL_TRACK);
            ty += 12;
            String p = cur + " / " + need;
            text(ctx, client, p, tx, ty, done ? COL_GREEN : COL_WHITE);
            ty += 13;
        }
        if (done) {
            text(ctx, client, "✔ Готово — к Старейшине", tx, ty, COL_GREEN);
        }

        // v85: дело дня Млады — мини-панель под трекером основного задания
        int daily = score(client, "e2_daily");
        if (daily >= 1 && daily <= 4) {
            String dname, dprog;
            boolean ddone = false;
            switch (daily) {
                case 1 -> { dname = "Убей 12 обычных тварей"; int v = score(client, "e2_dprog"); dprog = Math.min(v, 12) + "/12"; ddone = v >= 12; }
                case 2 -> { dname = "Собери 8 Цветков залива"; int v = countItem(client, "bay_flower"); dprog = v + "/8"; ddone = v >= 8; }
                case 3 -> { dname = "Убей 2 элитки"; int v = score(client, "e2_dprog"); dprog = Math.min(v, 2) + "/2"; ddone = v >= 2; }
                default -> { dname = "Повергни любого босса"; int v = score(client, "e2_dprog"); dprog = Math.min(v, 1) + "/1"; ddone = v >= 1; }
            }
            int dh = 8 + 13 * 3 + 6;
            panel(ctx, x, y + h + 6, w, dh);
            int dtx = x + 10, dty = y + h + 6 + 8;
            text(ctx, client, "✦ ДЕЛО ДНЯ · МЛАДА", dtx, dty, COL_GOLD);
            dty += 13;
            text(ctx, client, dname, dtx, dty, COL_WHITE);
            dty += 13;
            text(ctx, client, ddone ? "✔ готово — к Младе" : dprog, dtx, dty, ddone ? COL_GREEN : COL_WHITE);
        }
    }

    /** v84: ближайшая точка спавна под предикат (компас квеста). null вне integrated (конфиг пуст). */
    private static double[] nearestPack(MinecraftClient client, java.util.function.Predicate<SpawnConfig.Point> pred) {
        if (client.player == null || SpawnConfig.config == null || SpawnConfig.config.points == null) return null;
        double bx = 0, bz = 0, bd = Double.MAX_VALUE;
        boolean found = false;
        for (SpawnConfig.Point pt : SpawnConfig.config.points) {
            if (!pred.test(pt)) continue;
            double dx = pt.x - client.player.getX(), dz = pt.z - client.player.getZ();
            double d = dx * dx + dz * dz;
            if (d < bd) { bd = d; bx = pt.x; bz = pt.z; found = true; }
        }
        return found ? new double[]{bx, bz} : null;
    }

    /** v84: ближайшая из заданных точек {x,z}. */
    private static double[] nearestOf(MinecraftClient client, double[][] pts) {
        if (client.player == null) return null;
        double[] best = null;
        double bd = Double.MAX_VALUE;
        for (double[] t : pts) {
            double dx = t[0] - client.player.getX(), dz = t[1] - client.player.getZ();
            double d = dx * dx + dz * dz;
            if (d < bd) { bd = d; best = t; }
        }
        return best;
    }
}
