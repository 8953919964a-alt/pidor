package eiv2.spawn.mixin;

import net.minecraft.client.gui.DrawContext;
import net.minecraft.client.gui.RotatingCubeMapRenderer;
import net.minecraft.client.render.RenderLayer;
import net.minecraft.util.Identifier;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;

/** Главный экран: вместо ванильной вращающейся панорамы рисуем арт Эйвары на весь экран. */
@Mixin(RotatingCubeMapRenderer.class)
public abstract class TitlePanoramaMixin {
    private static final Identifier EIV2_BG = Identifier.of("eiv2spawn", "textures/gui/title_bg.png");

    @Inject(method = "render", at = @At("HEAD"), cancellable = true)
    private void eiv2$bg(DrawContext ctx, int width, int height, float alpha, float delta, CallbackInfo ci) {
        ctx.drawTexture(RenderLayer::getGuiTextured, EIV2_BG, 0, 0, 0f, 0f, width, height, 1920, 1080);
        ci.cancel();
    }
}
