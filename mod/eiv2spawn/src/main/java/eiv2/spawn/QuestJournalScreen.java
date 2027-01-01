package eiv2.spawn;

import net.minecraft.client.MinecraftClient;
import net.minecraft.client.gui.DrawContext;
import net.minecraft.client.gui.screen.Screen;
import net.minecraft.text.Text;
import net.minecraft.util.Formatting;
import org.lwjgl.glfw.GLFW;

import java.util.ArrayList;
import java.util.List;

/**
 * Журнал квестов (клавиша J, v73) в духе Cristalix /quests: список заданий со статусами
 * (✔ готово / ▶ активно / ! можно взять), справа описание, прогресс с полоской и награда.
 * Данные — скорборды e2_qstage/e2_qprog/e2_qneed + счёт предметов (цветки/осколки), как в трекере HUD.
 */
public class QuestJournalScreen extends Screen {
    private static final int PANEL_W = 440;
    private static final int PANEL_H = 288; // v84: +1 строка (вступление)
    private static final int ROW_H = 20;

    private record Quest(String title, String giver, String desc, String reward) {}

    private static final Quest[] QUESTS = {
            new Quest("Вступление: Сказительница", "Млада · дом у площади",
                    "Поговори со Сказительницей Младой в доме у площади (1005, 168) — она расскажет о мире и Лощинах.",
                    "15 XP · 10 монет"),
            new Quest("Первые мобы", "Старейшина Ульрик",
                    "Убей 10 обычных тварей за городом (белые имена у воды и полей).",
                    "41 XP · 50 монет · Звезда заточки ×1"),
            new Quest("Руки из озера", "Старейшина Ульрик",
                    "Собери 8 Цветков залива (красные маки у города и по берегу). Сдай Ульрику.",
                    "51 XP · 60 монет · Звезда заточки ×1"),
            new Quest("Слабые элитки", "Старейшина Ульрик",
                    "Убей Портового надзирателя или Стража маяка (ур. 3, красные имена).",
                    "85 XP · 100 монет · Звезда заточки ×1 · Хлеб ×4"),
            new Quest("Хранитель Маяка", "Старейшина Ульрик",
                    "Босс ур. 3 на северной арене у воды. Иди с вещами Слабых элиток.",
                    "136 XP · 150 монет · Благословенная звезда ×1"),
            new Quest("Боссы четвёртого ранга", "Старейшина Ульрик",
                    "Страж Карьера · Громила Залива · Хозяйка Глубин (боссы ур. 4).",
                    "170 XP · 300 монет · Благословенная звезда ×1"),
            new Quest("Левиафан-молодняк", "Старейшина Ульрик",
                    "Крутая элитка ур. 4 стережёт южные перевалы.",
                    "306 XP · 600 монет · Благословенная звезда ×2"),
            new Quest("Врата в Бездну", "Старейшина Ульрик",
                    "Собери 3 Осколка врат с боссов и сильных элиток и открой врата на юго-западной арене (902, 69, 304).",
                    "Доступ к рейд-боссу Архаэлю"),
            new Quest("Архаэль, Утопший Бог", "Старейшина Ульрик",
                    "Финальный босс локации 1 за вратами на юго-западной арене. Без живого злата не ходи.",
                    "Эссенция падшего · рецепты артефактов"),
            new Quest("Новая граница", "Старейшина Ульрик",
                    "Убей 15 обычных тварей новой границы — белых имён за кольцом дорог (восток, север, юг, запад). Старые твари тоже считаются.",
                    "400 XP · 800 монет · Благословенная звезда ×1"),
            new Quest("Элитки границы", "Старейшина Ульрик",
                    "Убей 2 красные элитки новой границы: Вождя Стада, Мёрзлого жреца, Матерь Топи, Теневого палача или Стража Бездны (ур. 7-9).",
                    "700 XP · 1500 монет · Благословенная звезда ×2"),
            new Quest("Боссы границы", "Старейшина Ульрик",
                    "Убей 3 боссов новой границы: Владыку Штормов (восток), Морозного колосса (север), Матерь Панцирей (юг), Повелителя Ночи (запад).",
                    "1200 XP · 3000 монет · Эссенция падшего ×1 · Благословенная звезда ×2"),
    };

    private int selected = 0;

    public QuestJournalScreen() {
        super(Text.literal("Журнал квестов"));
    }

    private int px() { return (width - PANEL_W) / 2; }
    private int py() { return (height - PANEL_H) / 2; }

    private static int score(String obj) {
        return AzerusHud.score(MinecraftClient.getInstance(), obj);
    }

    private static int count(String iid) {
        var c = MinecraftClient.getInstance();
        return c.player == null ? 0 : AzerusHud.countItem(c, iid);
    }

    /** Статус: 0 готово, 1 активно, 2 можно взять, 3 ещё закрыто. Индексы сдвинуты v84 (0 — вступление Млады). */
    private static int statusOf(int idx, int stage) {
        int intro = score("e2_intro");
        return switch (idx) {
            case 0 -> intro >= 3 ? 0 : 2;
            case 1 -> intro < 3 ? 3 : stage == 0 ? 2 : stage == 1 ? 1 : 0;
            case 2 -> stage == 2 ? 2 : stage == 21 ? 1 : (stage >= 3 ? 0 : 3);
            case 3 -> stage == 3 ? 1 : stage >= 4 ? 0 : 3;
            case 4 -> stage == 4 ? 1 : stage >= 5 ? 0 : 3;
            case 5 -> stage == 5 ? 1 : stage >= 6 ? 0 : 3;
            case 6 -> stage == 6 ? 1 : stage >= 7 ? 0 : 3;
            default -> stage == idx ? (stage == 8 ? 2 : 1) : stage > idx ? 0 : 3;
        };
    }

    private static String statusGlyph(int st) {
        return switch (st) {
            case 0 -> "✔";
            case 1 -> "▶";
            case 2 -> "!";
            default -> "—";
        };
    }

    private static int statusColor(int st) {
        return switch (st) {
            case 0 -> 0xFF63E06B;
            case 1, 2 -> 0xFFFFD75E;
            default -> 0xFF6B7585;
        };
    }

    private int[] progressOf(int idx, int stage) {
        return switch (idx) {
            case 1 -> stage == 1 ? new int[]{score("e2_qprog"), Math.max(1, score("e2_qneed"))} : new int[]{0, 0};
            case 2 -> stage == 21 ? new int[]{count("bay_flower"), 8} : new int[]{0, 0};
            case 7 -> stage == 7 ? new int[]{count("shard"), 3} : new int[]{0, 0};
            default -> (idx == stage) ? new int[]{score("e2_qprog"), Math.max(1, score("e2_qneed"))} : new int[]{0, 0};
        };
    }

    @Override
    public boolean mouseClicked(double mouseX, double mouseY, int button) {
        boolean handled = super.mouseClicked(mouseX, mouseY, button);
        int lx = px() + 10, ly = py() + 48;
        if (button == 0 && mouseX >= lx && mouseX < lx + 190 && mouseY >= ly && mouseY < ly + QUESTS.length * ROW_H) {
            selected = (int) ((mouseY - ly) / ROW_H);
            handled = true;
        }
        return handled;
    }

    @Override
    public boolean keyPressed(int keyCode, int scanCode, int modifiers) {
        if (keyCode == GLFW.GLFW_KEY_J) {
            this.close();
            return true;
        }
        return super.keyPressed(keyCode, scanCode, modifiers);
    }

    @Override
    public boolean shouldPause() {
        return false;
    }

    // v82: супер-рендер в конце вызывает renderBackground -> applyBlur, который в 1.21.4 блюрит
    // уже нарисованную панель («туман» в бестиарии/журнале). Глушим фон полностью.
    @Override
    public void renderBackground(DrawContext context, int mouseX, int mouseY, float delta) {
    }

    @Override
    public void render(DrawContext context, int mouseX, int mouseY, float delta) {
        context.fill(0, 0, this.width, this.height, 0xFF0B0E13); // v78: глухой фон вместо туманного блюра
        int x = px(), y = py();
        int stage = score("e2_qstage");

        context.fill(x, y, x + PANEL_W, y + PANEL_H, 0xFF14161C);
        context.drawBorder(x, y, PANEL_W, PANEL_H, 0xFF8A6D2F);
        context.fill(x + 1, y + 1, x + PANEL_W - 1, y + 2, 0xFF3A3F4A);
        context.drawText(this.textRenderer, "Журнал квестов", x + 10, y + 10, 0xFFD75F, false);
        context.drawText(this.textRenderer, "J — закрыть", x + PANEL_W - 82, y + 10, 0xFF8A8F9A, false);
        context.drawText(this.textRenderer, "Задания — у Старейшины Ульрика на площади", x + 10, y + 24, 0xFF8A8F9A, false);

        // список слева
        int lx = x + 10, ly = y + 48;
        for (int i = 0; i < QUESTS.length; i++) {
            int st = statusOf(i, stage);
            int ry = ly + i * ROW_H;
            if (i == selected) {
                context.fill(lx, ry - 1, lx + 190, ry + ROW_H - 3, 0xFF3A3F4A);
            }
            String glyph = statusGlyph(st);
            context.drawText(this.textRenderer, glyph, lx + 4, ry + 4, statusColor(st), false);
            int titleCol = st == 0 ? 0xFF8A8F9A : (i == selected ? 0xFFFFD75E : 0xFFE8E8E8);
            String t = this.textRenderer.trimToWidth(QUESTS[i].title, 168);
            context.drawText(this.textRenderer, t, lx + 20, ry + 4, titleCol, false);
        }

        context.fill(x + 208, y + 44, x + 209, y + PANEL_H - 12, 0xFF3A3F4A);

        // карточка справа
        int dx = x + 220, dw = PANEL_W - 232;
        if (selected >= 0 && selected < QUESTS.length) {
            Quest q = QUESTS[selected];
            int st = statusOf(selected, stage);
            context.drawText(this.textRenderer, q.title, dx, y + 48, 0xFFFFD75E, false);
            String stText = switch (st) {
                case 0 -> "Выполнено";
                case 1 -> "Активно";
                case 2 -> selected == 0 ? "Можно взять у Млады" : "Можно взять у Старейшины";
                default -> "Недоступно";
            };
            context.drawText(this.textRenderer, stText, dx, y + 62, statusColor(st), false);
            context.drawText(this.textRenderer, "Заказчик: " + q.giver, dx, y + 76, 0xFF9DB2C8, false);
            int cy = y + 98;
            for (var ordered : this.textRenderer.wrapLines(Text.literal(q.desc), dw)) {
                context.drawText(this.textRenderer, ordered, dx, cy, 0xFFE8E8E8, false);
                cy += 11;
            }
            int[] pr = progressOf(selected, stage);
            if (st == 1 && pr[1] > 0) {
                cy += 4;
                float frac = Math.max(0f, Math.min(1f, pr[0] / (float) pr[1]));
                context.fill(dx, cy, dx + dw, cy + 8, 0x73000000);
                int fw = Math.round(dw * frac);
                if (fw > 0) {
                    context.fill(dx, cy, dx + fw, cy + 8, 0xFF3D9BFF);
                    context.fill(dx, cy, dx + fw, cy + 4, 0x2EFFFFFF);
                }
                cy += 12;
                boolean doneP = pr[0] >= pr[1];
                context.drawText(this.textRenderer, pr[0] + " / " + pr[1], dx, cy, doneP ? 0xFF63E06B : 0xFFE8E8E8, false);
                if (doneP) context.drawText(this.textRenderer, " — можно сдавать", dx + this.textRenderer.getWidth(pr[0] + " / " + pr[1]), cy, 0xFF63E06B, false);
                cy += 14;
            }
            cy += 6;
            context.drawText(this.textRenderer, "Награда:", dx, cy, 0xFF9DB2C8, false);
            cy += 12;
            for (var ordered : this.textRenderer.wrapLines(Text.literal(q.reward), dw)) {
                context.drawText(this.textRenderer, ordered, dx, cy, 0xFFD75F, false);
                cy += 11;
            }
            // подсказка по статусу
            String hint = switch (st) {
                case 0 -> "Задание выполнено.";
                case 1 -> "Цель — у Старейшины " + (pr[1] > 0 && pr[0] >= pr[1] ? "(можно сдавать, знак ? над NPC)" : "") + ".";
                case 2 -> selected == 0 ? "Найди Младу в доме у площади (1005, 168) — над ней знак !." : "Возьми задание у Старейшины Ульрика (знак ! над NPC).";
                default -> "Сначала выполни предыдущие задания.";
            };
            cy += 8;
            for (var ordered : this.textRenderer.wrapLines(Text.literal(hint), dw)) {
                context.drawText(this.textRenderer, ordered, dx, cy, 0xFF8A8F9A, false);
                cy += 11;
            }
        }

        super.render(context, mouseX, mouseY, delta);
    }
}
