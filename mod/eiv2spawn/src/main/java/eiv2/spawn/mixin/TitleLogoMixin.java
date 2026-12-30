package eiv2.spawn.mixin;

import net.minecraft.client.gui.DrawContext;
import net.minecraft.client.gui.LogoDrawer;
import net.minecraft.client.render.RenderLayer;
import net.minecraft.util.Identifier;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;

/** Главный экран: вместо логотипа MINECRAFT — золотой логотип EIVARA II. */
@Mixin(LogoDrawer.class)
public abstract class TitleLogoMixin {
    private static final Identifier EIV2_LOGO = Identifier.of("eiv2spawn", "textures/gui/title_logo.png");

    private static void eiv2$drawLogo(DrawContext ctx, int width) {
        int logoW = Math.min(width, 1024);
        int logoH = logoW / 2;
        ctx.drawTexture(RenderLayer::getGuiTextured, EIV2_LOGO, (width - logoW) / 2, 30, 0f, 0f, logoW, logoH, 1024, 512);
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
