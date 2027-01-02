package eiv2.spawn;

import net.minecraft.client.MinecraftClient;
import net.minecraft.client.gui.DrawContext;
import net.minecraft.client.gui.screen.Screen;
import net.minecraft.client.gui.widget.ButtonWidget;
import net.minecraft.client.gui.widget.TextFieldWidget;
import net.minecraft.registry.Registries;
import net.minecraft.text.Text;
import net.minecraft.util.Formatting;
import net.minecraft.util.Identifier;
import org.lwjgl.glfw.GLFW;

import java.util.ArrayList;
import java.util.List;

/** Бестиарий Эйвары (клавиша X): вкладки «Предметы» / «Мобы» / «Боссы», поиск и подробная карточка. Данные — BestiaryData. */
public class BestiaryScreen extends Screen {
    private enum Tab { ITEMS, MOBS, BOSSES }

    private static final int PANEL_W = 440;
    private static final int PANEL_H = 272;
    private static final int ROW_H = 16;

    private Tab tab = Tab.ITEMS;
    private TextFieldWidget search;
    private ButtonWidget tabItems, tabMobs, tabBosses;
    private final List<BestiaryData.Entry> view = new ArrayList<>();
    private int selected = 0;
    private int scroll = 0;

    public BestiaryScreen() {
        super(Text.literal("Бестиарий"));
    }

    private int px() { return (width - PANEL_W) / 2; }
    private int py() { return (height - PANEL_H) / 2; }
    private int listX() { return px() + 10; }
    private int listY() { return py() + 72; }
    private int listW() { return 196; }
    private int visibleRows() { return (py() + PANEL_H - 12 - listY()) / ROW_H; }

    // v85: счётчики убийств — объективы e2_k<typeId>; порядок MOBS в BestiaryData против typeId точек
    private static final int[] MOB_TYPEIDS = {1, 5, 4, 2, 3, 6, 7, 8, 10, 11, 9, 13, 12, 14, 16, 15, 17, 31, 32, 33, 34, 35};

    private int typeIdOf(BestiaryData.Entry e) {
        return switch (tab) {
            case BOSSES -> { int i = BestiaryData.BOSSES.indexOf(e); yield i >= 0 ? 21 + i : -1; }
            case MOBS -> { int i = BestiaryData.MOBS.indexOf(e); yield i >= 0 && i < MOB_TYPEIDS.length ? MOB_TYPEIDS[i] : -1; }
            case ITEMS -> -1;
        };
    }

    private int killsOf(BestiaryData.Entry e) {
        int tid = typeIdOf(e);
        if (tid < 0) return 0;
        try { return AzerusHud.score(MinecraftClient.getInstance(), "e2_k" + tid); } catch (Throwable ex) { return 0; }
    }

    @Override
    protected void init() {
        super.init();
        int x = px(), y = py();
        tabItems = addDrawableChild(ButtonWidget.builder(Text.literal("Предметы"), b -> switchTab(Tab.ITEMS))
                .dimensions(x + 10, y + 22, 136, 18).build());
        tabMobs = addDrawableChild(ButtonWidget.builder(Text.literal("Мобы"), b -> switchTab(Tab.MOBS))
                .dimensions(x + 150, y + 22, 136, 18).build());
        tabBosses = addDrawableChild(ButtonWidget.builder(Text.literal("Боссы"), b -> switchTab(Tab.BOSSES))
                .dimensions(x + 290, y + 22, 140, 18).build());

        search = new TextFieldWidget(this.textRenderer, listX(), y + 46, listW() - 34, 16, Text.literal("Поиск"));
        search.setPlaceholder(Text.literal("Поиск...").formatted(Formatting.DARK_GRAY));
        search.setChangedListener(s -> {
            scroll = 0;
            selected = 0;
            refresh();
        });
        addDrawableChild(search);

        addDrawableChild(ButtonWidget.builder(Text.literal("↑"), b -> scrollBy(-3))
                .dimensions(listX() + listW() - 30, y + 46, 14, 8).build());
        addDrawableChild(ButtonWidget.builder(Text.literal("↓"), b -> scrollBy(3))
                .dimensions(listX() + listW() - 30, y + 55, 14, 8).build());

        refresh();
    }

    private void switchTab(Tab t) {
        tab = t;
        scroll = 0;
        selected = 0;
        refresh();
    }

    private List<BestiaryData.Entry> all() {
        return switch (tab) {
            case ITEMS -> BestiaryData.ITEMS;
            case MOBS -> BestiaryData.MOBS;
            case BOSSES -> BestiaryData.BOSSES;
        };
    }

    private void refresh() {
        String q = search == null ? "" : search.getText().trim().toLowerCase();
        view.clear();
        for (BestiaryData.Entry e : all()) {
            if (q.isEmpty() || e.name.toLowerCase().contains(q) || e.sub.toLowerCase().contains(q)) {
                view.add(e);
            }
        }
        if (selected >= view.size()) selected = Math.max(0, view.size() - 1);
        int maxScroll = Math.max(0, view.size() - visibleRows());
        if (scroll > maxScroll) scroll = maxScroll;
        if (scroll < 0) scroll = 0;
    }

    private void scrollBy(int d) {
        scroll += d;
        int maxScroll = Math.max(0, view.size() - visibleRows());
        if (scroll > maxScroll) scroll = maxScroll;
        if (scroll < 0) scroll = 0;
    }

    @Override
    public boolean mouseScrolled(double mouseX, double mouseY, double horizontalAmount, double verticalAmount) {
        if (verticalAmount != 0) {
            scrollBy(verticalAmount > 0 ? -2 : 2);
            return true;
        }
        return super.mouseScrolled(mouseX, mouseY, horizontalAmount, verticalAmount);
    }

    @Override
    public boolean mouseClicked(double mouseX, double mouseY, int button) {
        boolean handled = super.mouseClicked(mouseX, mouseY, button);
        if (button == 0 && mouseX >= listX() && mouseX < listX() + listW()
                && mouseY >= listY() && mouseY < listY() + visibleRows() * ROW_H) {
            int idx = scroll + (int) ((mouseY - listY()) / ROW_H);
            if (idx >= 0 && idx < view.size()) {
                selected = idx;
                handled = true;
            }
        }
        return handled;
    }

    @Override
    public boolean keyPressed(int keyCode, int scanCode, int modifiers) {
        if (keyCode == GLFW.GLFW_KEY_X && (search == null || !search.isFocused())) {
            this.close();
            return true;
        }
        return super.keyPressed(keyCode, scanCode, modifiers);
    }

    @Override
    public boolean shouldPause() {
        return false;
    }

    private void drawItemIcon(DrawContext ctx, String mat, int x, int y) {
        if (mat == null || mat.isEmpty()) return;
        try {
            Identifier id = Identifier.tryParse(mat);
            if (id == null) return;
            var item = Registries.ITEM.get(id);
            if (item == null) return;
            ctx.drawItem(new net.minecraft.item.ItemStack(item), x, y);
        } catch (Throwable ignored) {
        }
    }

    // v82: супер-рендер в конце вызывает renderBackground -> applyBlur, который в 1.21.4 блюрит
    // уже нарисованную панель («туман» в бестиарии/журнале). Глушим фон полностью.
    @Override
    public void renderBackground(DrawContext context, int mouseX, int mouseY, float delta) {
    }

    @Override
    public void render(DrawContext context, int mouseX, int mouseY, float delta) {
        context.fill(0, 0, this.width, this.height, 0xFF0B0E13); // v78: глухой фон вместо туманного блюра
        refresh();

        int x = px(), y = py();

        if (tabItems != null) {
            tabItems.setMessage(styleTab("Предметы", tab == Tab.ITEMS));
            tabMobs.setMessage(styleTab("Мобы", tab == Tab.MOBS));
            tabBosses.setMessage(styleTab("Боссы", tab == Tab.BOSSES));
        }

        // панель
        context.fill(x, y, x + PANEL_W, y + PANEL_H, 0xFF14161C); // v82: непрозрачная панель
        context.drawBorder(x, y, PANEL_W, PANEL_H, 0xFF8A6D2F);
        context.fill(x + 1, y + 1, x + PANEL_W - 1, y + 2, 0xFF3A3F4A);

        context.drawText(this.textRenderer, "Бестиарий Эйвары", x + 10, y + 10, 0xFFD75F, false);
        context.drawText(this.textRenderer, "X — закрыть", x + PANEL_W - 76, y + 10, 0xFF8A8F9A, false);

        // список
        int ly = listY();
        int rows = Math.min(visibleRows(), view.size() - scroll);
        for (int i = 0; i < rows; i++) {
            BestiaryData.Entry e = view.get(scroll + i);
            int ry = ly + i * ROW_H;
            boolean sel = (scroll + i) == selected;
            if (sel) {
                context.fill(listX(), ry - 1, listX() + listW(), ry + ROW_H - 2, 0xFF3A3F4A);
            }
            boolean hasIcon = e.mat != null && !e.mat.isEmpty();
            if (hasIcon) drawItemIcon(context, e.mat, listX() + 2, ry);
            int tx = listX() + (hasIcon ? 22 : 4);
            int kills = killsOf(e); // v85: счётчик убийств справа в строке
            String suffix = kills > 0 ? "✦" + kills : "";
            int suffixW = suffix.isEmpty() ? 0 : this.textRenderer.getWidth(suffix) + 4;
            String label = this.textRenderer.trimToWidth(e.name, listX() + listW() - tx - 4 - suffixW);
            context.drawText(this.textRenderer, label, tx, ry + 4, sel ? 0xFFD75F : 0xFFE8E8E8, false);
            if (!suffix.isEmpty()) {
                context.drawText(this.textRenderer, suffix, listX() + listW() - 4 - this.textRenderer.getWidth(suffix), ry + 4, 0xFFD75F, false);
            }
        }
        if (view.isEmpty()) {
            context.drawText(this.textRenderer, "Ничего не найдено", listX() + 4, ly + 4, 0xFF8A8F9A, false);
        }
        String footer = view.size() + " записей"; // v85: общий прогресс «убито видов X из N»
        if (tab != Tab.ITEMS) {
            int disc = 0;
            for (BestiaryData.Entry ae : all()) if (killsOf(ae) > 0) disc++;
            footer += " · убито видов: " + disc + "/" + all().size();
        }
        context.drawText(this.textRenderer, footer, listX(), y + PANEL_H - 10, 0xFF8A8F9A, false);

        // карточка
        int dx = px() + 220;
        int dw = PANEL_W - 230;
        context.fill(dx - 6, y + 44, dx - 5, y + PANEL_H - 12, 0xFF3A3F4A);
        if (!view.isEmpty() && selected < view.size()) {
            BestiaryData.Entry e = view.get(selected);
            boolean hasIcon = e.mat != null && !e.mat.isEmpty();
            int headerY = y + 48;
            if (hasIcon) {
                context.getMatrices().push();
                context.getMatrices().translate(dx + dw - 34, headerY - 4, 0);
                context.getMatrices().scale(2.0f, 2.0f, 1.0f);
                drawItemIcon(context, e.mat, 0, 0);
                context.getMatrices().pop();
            }
            String title = this.textRenderer.trimToWidth(e.name, dw - (hasIcon ? 40 : 0));
            context.drawText(this.textRenderer, title, dx, headerY, 0xFFD75F, false);
            context.drawText(this.textRenderer, e.sub, dx, headerY + 11, 0xFF9DB2C8, false);
            int tid = typeIdOf(e); // v85: строка «Убито: N» в карточке
            if (tid > 0) {
                int k = killsOf(e);
                context.drawText(this.textRenderer, "Убито: " + k, dx, headerY + 22, k > 0 ? 0xFF63E06B : 0xFF8A8F9A, false);
            }
            int cy = headerY + (tid > 0 ? 42 : 30);
            for (String line : e.lines) {
                if (cy > y + PANEL_H - 16) break;
                if (line.isEmpty()) {
                    cy += 5;
                    continue;
                }
                for (var ordered : this.textRenderer.wrapLines(Text.literal(line), dw)) {
                    if (cy > y + PANEL_H - 16) break;
                    context.drawText(this.textRenderer, ordered, dx, cy, 0xFFE8E8E8, false);
                    cy += 10;
                }
            }
        } else {
            context.drawText(this.textRenderer, "Выберите запись слева", dx, y + 48, 0xFF8A8F9A, false);
        }

        super.render(context, mouseX, mouseY, delta);
    }

    private Text styleTab(String label, boolean active) {
        return Text.literal(active ? "▶ " + label : label)
                .formatted(active ? Formatting.GOLD : Formatting.GRAY);
    }
}
