package eiv2.spawn;

import net.minecraft.client.gui.DrawContext;
import net.minecraft.client.gui.screen.Screen;
import net.minecraft.text.Text;
import net.minecraft.util.Formatting;

/**
 * v77: экран смерти в духе Elden Ring — чистая чернота и «ВЫ ПОГИБЛИ».
 * Кнопок нет: возрождение автоматическое через 2 секунды (DeathManager на сервере).
 * Подменяется вместо ванильного DeathScreen на клиенте (Eiv2SpawnClient).
 */
public class DeathScreen extends Screen {
    public DeathScreen() {
        super(Text.literal("ВЫ ПОГИБЛИ"));
    }

    // v82: супер-рендер в конце вызывает renderBackground -> applyBlur, который в 1.21.4 блюрит
    // уже нарисованную панель («туман» в бестиарии/журнале). Глушим фон полностью.
    @Override
    public void renderBackground(DrawContext context, int mouseX, int mouseY, float delta) {
    }

    @Override
    public void render(DrawContext context, int mouseX, int mouseY, float delta) {
        context.fill(0, 0, this.width, this.height, 0xFF000000);
        Text t = Text.literal("ВЫ ПОГИБЛИ").formatted(Formatting.DARK_RED, Formatting.BOLD);
        int w = this.textRenderer.getWidth(t);
        context.getMatrices().push();
        context.getMatrices().scale(4.0F, 4.0F, 1.0F); // v85: крупная надпись на весь экран
        // v89: координаты — в масштабированном пространстве (экран = width/4), центр = width/8;
        // раньше стояло width/4 → надпись уезжала в правый нижний угол
        context.drawText(this.textRenderer, t, (this.width / 8) - w / 2, this.height / 8 - 4, 0xFFFF2222, false);
        context.getMatrices().pop();
        super.render(context, mouseX, mouseY, delta);
    }

    // v101: Esc НЕ закрываем экран смерти — иначе клиент остаётся «мёртвым» без экрана
    // (дефолтный Screen.keyPressed по Esc зовёт close()), движения нет, предметы не берутся.
    @Override
    public boolean keyPressed(int keyCode, int scanCode, int modifiers) {
        return true;
    }

    @Override
    public boolean shouldPause() {
        return false;
    }
}
