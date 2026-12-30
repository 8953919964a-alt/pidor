package eiv2.spawn.mixin;

import eiv2.spawn.AzerusHud;
import net.minecraft.client.MinecraftClient;
import net.minecraft.client.gui.DrawContext;
import net.minecraft.client.render.GameRenderer;
import net.minecraft.client.render.RenderTickCounter;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;

/**
 * Кастомный HUD поверх открытых экранов: GameRenderer.render уже отработал
 * (мир + ванильный HUD + экран), поэтому панель мода всегда сверху всех.
 * Без открытого экрана HUD рисует обычный HudRenderCallback (см. Eiv2SpawnClient).
 */
@Mixin(GameRenderer.class)
public abstract class HudTopMixin {
    @Inject(method = "render", at = @At("TAIL"))
    private void eiv2$hudOnTop(RenderTickCounter tickCounter, boolean tick, CallbackInfo ci) {
        try {
            MinecraftClient client = MinecraftClient.getInstance();
            if (client == null || client.player == null || client.world == null) return;
            if (client.currentScreen == null) return; // без экрана работает HudRenderCallback
            if (client.player.isSpectator()) return;
            DrawContext ctx = new DrawContext(client, client.getBufferBuilders().getEffectVertexConsumerProvider());
            AzerusHud.render(ctx, tickCounter);
            ctx.draw();
        } catch (Throwable ignored) {
        }
    }
}
