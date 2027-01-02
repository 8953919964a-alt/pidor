package eiv2.spawn;

import net.minecraft.client.MinecraftClient;
import net.minecraft.client.font.TextRenderer;
import net.minecraft.client.gui.DrawContext;
import net.minecraft.item.ItemStack;
import net.minecraft.nbt.NbtCompound;
import net.minecraft.text.Text;

import java.util.ArrayList;
import java.util.List;

/**
 * Кастомный тултип-карточка в стиле Azerus (v72): вместо ванильной коробки рисуем панель
 * с крупной иконкой в рамке цвета предмета, названием, типом, статами в две колонки,
 * сегментами заточки и подсказкой. Работает только для предметов Эйвары (custom_data.e2_item);
 * остальные предметы — обычный ванильный тултип.
 */
public class TooltipCard {
    private static final int COL_PANEL = 0xF2141A22;
    private static final int COL_BORDER = 0xFF8A6D2F;
    private static final int COL_GOLD = 0xFFFFD75E;
    private static final int COL_LABEL = 0xFFC7D0DC;
    private static final int COL_TYPE = 0xFF9AA7B8;
    private static final int COL_FOOT = 0xFF7E8CA0;
    private static final int COL_DIV = 0xFF3A3F4A;
    private static final int COL_CELL = 0xFF0D1117;
    private static final int COL_CELL_IN = 0xFF1E2836;

    private record Row(String label, String value, int color) {}

    private static String fmtTenths(int t) {
        int whole = t / 10;
        int frac = Math.abs(t % 10);
        return frac == 0 ? String.valueOf(whole) : whole + "." + frac;
    }

    private static String typeLine(String iid) {
        if (iid.startsWith("sword_")) return "Меч • Мечник";
        if (iid.startsWith("axe_")) return "Топор • Танк";
        if (iid.startsWith("wand_") || iid.startsWith("staff_") || iid.startsWith("scep_")) return "Посох • Маг";
        if (iid.startsWith("shield")) return "Щит";
        if (iid.startsWith("helm_") || iid.startsWith("chest_") || iid.startsWith("legs_") || iid.startsWith("boots_")) return "Броня";
        return "Материал • Ресурс";
    }

    /** Наш ли предмет (custom_data.e2_item) — для отмены ванильного тултипа в TooltipMixin. */
    public static boolean isOur(ItemStack stack) {
        try {
            NbtCompound cd = Sharpen.customData(stack);
            return cd != null && cd.contains("e2_item");
        } catch (Throwable ignored) {
            return false;
        }
    }

    /** Рисует карточку, если предмет наш. Возвращает true — ванильный тултип отменять. */
    public static boolean tryDraw(DrawContext ctx, ItemStack stack, ItemStack cursorStack, int mouseX, int mouseY) {
        boolean zPushed = false; // v90: подъём карточки по Z (см. ниже), при исключении — pop в catch
        try {
            if (stack == null || stack.isEmpty()) return false;
            NbtCompound cd = Sharpen.customData(stack);
            if (cd == null || !cd.contains("e2_item")) return false;
            String iid = cd.getString("e2_item");
            boolean gear = cd.getInt("e2_gear") == 1;
            int tier = cd.getInt("e2_tier");
            int enh = cd.getInt("e2_enh");
            MinecraftClient client = MinecraftClient.getInstance();
            TextRenderer tr = client.textRenderer;

            Text nameText = stack.getName();
            String name = nameText.getString();
            String type = typeLine(iid);
            int nameColor = COL_GOLD;
            try {
                var c = nameText.getStyle().getColor();
                if (c != null) nameColor = 0xFF000000 | (c.getRgb() & 0xFFFFFF);
            } catch (Throwable ignored) {
            }

            List<Row> rows = new ArrayList<>();
            int dp = cd.getInt("e2_dp"), dm = cd.getInt("e2_dm");
            if (dp != 0) rows.add(new Row("Физ. урон", fmtTenths(dp), 0xFFFF6B5E));
            if (dm != 0) rows.add(new Row("Маг. урон", fmtTenths(dm), 0xFFFF8BF5));
            if (cd.getInt("e2_crit") != 0) rows.add(new Row("Крит", cd.getInt("e2_crit") + "%", 0xFFFFE75E));
            if (cd.getInt("e2_vamp") != 0) rows.add(new Row("Вампиризм", cd.getInt("e2_vamp") + "%", 0xFFFF7A6B));
            if (cd.getInt("e2_tag") != 0) rows.add(new Row("Метка", cd.getInt("e2_tag") + "%", 0xFF55FFFF));
            if (cd.getInt("e2_par") != 0) rows.add(new Row("Физ. броня", "+" + cd.getInt("e2_par"), 0xFFFFFFFF));
            if (cd.getInt("e2_marm") != 0) rows.add(new Row("Маг. броня", "+" + cd.getInt("e2_marm"), 0xFF6B8CFF));
            if (cd.getInt("e2_res") != 0) rows.add(new Row("Сопротивление", "+" + cd.getInt("e2_res"), 0xFFAAAAAA));
            if (cd.getInt("e2_hp") != 0) rows.add(new Row("Здоровье", "+" + cd.getInt("e2_hp"), 0xFF55FF55));

            // подвал: шанс заточки (если звезда на курсоре/в руках) или обычная подсказка
            String foot1 = null, foot2 = null;
            int foot1Col = COL_FOOT;
            int starKind = -1;
            if (gear && Sharpen.isEnhanceable(stack)) {
                if (cursorStack != null) starKind = Sharpen.starKind(cursorStack);
                if (starKind < 0 && client.player != null) {
                    starKind = Sharpen.starKind(client.player.getMainHandStack());
                    if (starKind < 0) starKind = Sharpen.starKind(client.player.getOffHandStack());
                }
            }
            if (gear && starKind >= 0) {
                if (enh >= 10) {
                    foot1 = "Заточка максимальная: +10";
                    foot1Col = COL_GOLD;
                } else {
                    foot1 = "Шанс заточки: " + Sharpen.CHANCE[Math.max(0, enh)] + "%";
                    foot1Col = COL_GOLD;
                    foot2 = starKind == 0 ? "При провале предмет сломается" : "При провале: предмет цел, −1 уровень";
                }
            } else if (gear) {
                foot1 = "ЛКМ звездой по предмету — заточка";
            }

            // ширина: заголовок и строки статов
            int w = 8 + 34 + 8 + Math.max(tr.getWidth(name), tr.getWidth(type)) + 8;
            for (Row r : rows) {
                w = Math.max(w, 10 + tr.getWidth(r.label) + 12 + tr.getWidth(r.value) + 10);
            }
            if (foot1 != null) w = Math.max(w, tr.getWidth(foot1) + 20);
            if (foot2 != null) w = Math.max(w, tr.getWidth(foot2) + 20);
            if (tier > 0) { // длинное название не должно залезать под чип тира в правом углу
                w = Math.max(w, 8 + 34 + 8 + tr.getWidth(name) + 8 + tr.getWidth("T" + tier) + 8 + 8);
            }
            w = Math.max(180, Math.min(250, w));

            int h = 8 + 34 + 7 + 1 + 6 + rows.size() * 12;
            if (gear) h += 12 + 8; // строка «Заточка +N» + сегменты
            if (foot1 != null) h += 25; // v88: подвал фактически занимает 5+5+10 — раньше текст вылезал на нижнюю рамку
            if (foot2 != null) h += 10;

            int sw = ctx.getScaledWindowWidth(), sh = ctx.getScaledWindowHeight();
            int x = mouseX + 14, y = mouseY - 6;
            if (x + w > sw - 2) x = mouseX - w - 6;
            if (y + h > sh - 2) y = sh - h - 2;
            if (x < 2) x = 2;
            if (y < 2) y = 2;

            // v90: GUI-предметы рисуются на z=+150 (и отложенно, после экрана) — поэтому иконки
            // слотов оказывались поверх карточки при любом порядке. Ванильный тултип поднимается
            // на z=400; делаем так же — карточка гарантированно поверх предметов.
            ctx.getMatrices().push();
            ctx.getMatrices().translate(0.0, 0.0, 400.0);
            zPushed = true;

            // тень и панель
            ctx.fill(x + 2, y + 3, x + w + 2, y + h + 3, 0xA0000000);
            ctx.fill(x, y, x + w, y + h, COL_PANEL);
            ctx.drawBorder(x, y, w, h, COL_BORDER);
            ctx.fill(x, y, x + w, y + 2, COL_GOLD);

            // иконка в рамке цвета предмета
            int icx = x + 8, icy = y + 8;
            ctx.fill(icx, icy, icx + 34, icy + 34, COL_CELL);
            ctx.drawBorder(icx, icy, 34, 34, nameColor);
            ctx.fill(icx + 3, icy + 3, icx + 31, icy + 31, COL_CELL_IN);
            ctx.getMatrices().push();
            ctx.getMatrices().translate(icx + 9, icy + 9, 0);
            ctx.getMatrices().scale(1.0f, 1.0f, 1.0f);
            ctx.drawItem(stack, 0, 0);
            ctx.getMatrices().pop();

            // название, тип, чип тира
            int tx = icx + 34 + 8;
            ctx.drawText(tr, nameText, tx, icy + 1, nameColor, true);
            ctx.drawText(tr, type, tx, icy + 13, COL_TYPE, true);
            if (tier > 0) {
                String chip = "T" + tier;
                int cw = tr.getWidth(chip) + 8;
                int chx = x + w - cw - 8;
                ctx.fill(chx, icy + 1, chx + cw, icy + 12, 0xFF2A3547);
                ctx.drawBorder(chx, icy + 1, cw, 11, COL_BORDER);
                ctx.drawText(tr, chip, chx + 4, icy + 3, COL_GOLD, true);
            }

            int cy = icy + 34 + 7;
            ctx.fill(x + 8, cy, x + w - 8, cy + 1, COL_DIV);
            cy += 6;
            for (Row r : rows) {
                ctx.drawText(tr, r.label, x + 10, cy, COL_LABEL, true);
                ctx.drawText(tr, r.value, x + w - 10 - tr.getWidth(r.value), cy, r.color, true);
                cy += 12;
            }

            if (gear) {
                ctx.drawText(tr, "Заточка", x + 10, cy, COL_LABEL, true);
                String ev = "+" + enh;
                ctx.drawText(tr, ev, x + w - 10 - tr.getWidth(ev), cy, COL_GOLD, true);
                cy += 12;
                int segW = (w - 20 - 9 * 3) / 10;
                for (int i = 0; i < 10; i++) {
                    int fillCol = i < enh ? COL_GOLD : 0xFF2A3547;
                    int sx = x + 10 + i * (segW + 3);
                    ctx.fill(sx, cy, sx + segW, cy + 5, fillCol);
                    ctx.drawBorder(sx, cy, segW, 5, i < enh ? COL_BORDER : COL_DIV);
                }
                cy += 8;
            }

            if (foot1 != null) {
                cy += 5;
                ctx.fill(x + 8, cy, x + w - 8, cy + 1, COL_DIV);
                cy += 5;
                ctx.drawText(tr, foot1, x + 10, cy, foot1Col, true);
                cy += 10;
                if (foot2 != null) {
                    ctx.drawText(tr, foot2, x + 10, cy, starKind == 0 ? 0xFFFF6B5E : 0xFF55FFFF, true);
                }
            }
            ctx.getMatrices().pop();
            zPushed = false;
            return true;
        } catch (Throwable ignored) {
            if (zPushed) {
                try { ctx.getMatrices().pop(); } catch (Throwable ignored2) { }
            }
            return false;
        }
    }
}
