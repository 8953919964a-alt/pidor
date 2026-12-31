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

    @Override
    public void render(DrawContext context, int mouseX, int mouseY, float delta) {
        context.fill(0, 0, this.width, this.height, 0xFF000000);
        Text t = Text.literal("ВЫ ПОГИБЛИ").formatted(Formatting.DARK_RED, Formatting.BOLD);
        int w = this.textRenderer.getWidth(t);
        context.getMatrices().push();
        context.getMatrices().scale(3.0F, 3.0F, 1.0F);
        context.drawText(this.textRenderer, t, (this.width / 3) - w / 2, this.height / 3, 0xFFFF2222, false);
        context.getMatrices().pop();
        super.render(context, mouseX, mouseY, delta);
    }

    @Override
    public boolean shouldPause() {
        return false;
    }
}
