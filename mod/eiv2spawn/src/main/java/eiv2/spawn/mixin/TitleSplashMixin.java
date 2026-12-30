package eiv2.spawn.mixin;

import net.minecraft.client.font.TextRenderer;
import net.minecraft.client.gui.DrawContext;
import net.minecraft.client.gui.screen.TitleScreen;
import net.minecraft.text.Text;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Redirect;

/** Главный экран — только картинка: глушим ванильный жёлтый сплеш-текст. */
@Mixin(TitleScreen.class)
public abstract class TitleSplashMixin {
    @Redirect(method = "render",
            at = @At(value = "INVOKE",
                    target = "Lnet/minecraft/client/gui/DrawContext;drawCenteredTextWithShadow(Lnet/minecraft/client/font/TextRenderer;Lnet/minecraft/text/Text;III)V"))
    private void eiv2$splash(DrawContext self, TextRenderer textRenderer, Text text, int x, int y, int color) {
        // ничего не рисуем
    }
}
