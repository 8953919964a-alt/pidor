package eiv2.spawn.mixin;

import net.minecraft.client.gui.DrawContext;
import net.minecraft.client.gui.screen.Screen;
import net.minecraft.client.render.RenderLayer;
import net.minecraft.util.Identifier;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Redirect;

/** Остальные меню (выбор мира, настройки): арт Эйвары вместо земли, слегка затемнён. */
@Mixin(Screen.class)
public abstract class MenuBackgroundMixin {
    private static final Identifier EIV2_BG = Identifier.of("eiv2spawn", "textures/gui/title_bg.png");

    @Redirect(method = "renderBackground",
            at = @At(value = "INVOKE",
                    target = "Lnet/minecraft/client/gui/screen/Screen;renderBackgroundTexture(Lnet/minecraft/client/gui/DrawContext;Lnet/minecraft/util/Identifier;IIFFII)V"))
    private static void eiv2$bg(DrawContext ctx, Identifier texture, int width, int height,
                                float alpha, float scale, int texW, int texH) {
        ctx.drawTexture(RenderLayer::getGuiTextured, EIV2_BG, 0, 0, 0f, 0f, width, height, 1920, 1080);
        ctx.fill(0, 0, width, height, 0x44000000);
    }
}
