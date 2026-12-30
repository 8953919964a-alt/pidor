package eiv2.spawn.mixin;

import net.minecraft.client.gui.DrawContext;
import net.minecraft.client.gui.LogoDrawer;
import net.minecraft.client.render.RenderLayer;
import net.minecraft.util.Identifier;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;

/** Главный экран — только картинка: логотип (vanilla и наш) не рисуем. */
@Mixin(LogoDrawer.class)
public abstract class TitleLogoMixin {
    private static final Identifier EIV2_LOGO = Identifier.of("eiv2spawn", "textures/gui/title_logo.png");

    private static void eiv2$drawLogo(DrawContext ctx, int width) {
        // v63: на главном экране только картинка — логотип не рисуем
    }

    @Inject(method = "draw(Lnet/minecraft/client/gui/DrawContext;IF)V", at = @At("HEAD"), cancellable = true)
    private void eiv2$logo3(DrawContext ctx, int width, float alpha, CallbackInfo ci) {
        eiv2$drawLogo(ctx, width);
        ci.cancel();
    }

    @Inject(method = "draw(Lnet/minecraft/client/gui/DrawContext;IFI)V", at = @At("HEAD"), cancellable = true)
    private void eiv2$logo4(DrawContext ctx, int width, float alpha, int baseY, CallbackInfo ci) {
        eiv2$drawLogo(ctx, width);
        ci.cancel();
    }
}
