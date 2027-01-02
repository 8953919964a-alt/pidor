package eiv2.spawn.mixin;

import net.minecraft.client.gui.DrawContext;
import net.minecraft.client.gui.hud.InGameHud;
import net.minecraft.client.render.RenderTickCounter;
import net.minecraft.entity.player.PlayerEntity;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;

/** Прячем ванильные сытость и опыт (бар + цифра уровня): их заменяет кастомный HUD мода. */
@Mixin(InGameHud.class)
public abstract class InGameHudMixin {
    @Inject(method = "renderFood", at = @At("HEAD"), cancellable = true)
    private void eiv2$hideFood(DrawContext context, PlayerEntity player, int x, int y, CallbackInfo ci) {
        ci.cancel();
    }

    @Inject(method = "renderExperienceBar", at = @At("HEAD"), cancellable = true)
    private void eiv2$hideXpBar(DrawContext context, int x, CallbackInfo ci) {
        ci.cancel();
    }

    @Inject(method = "renderHealthBar", at = @At("HEAD"), cancellable = true)
    private void eiv2$hideHealthBar(DrawContext context, PlayerEntity player, int a, int b, int c, int d, float e, int f, int g, int h, boolean i, CallbackInfo ci) {
        ci.cancel();
    }

    @Inject(method = "renderExperienceLevel", at = @At("HEAD"), cancellable = true)
    private void eiv2$hideXpLevel(DrawContext context, RenderTickCounter tick, CallbackInfo ci) {
        ci.cancel();
    }

    // v92: ванильные иконки брони рисовались поверх кастомной HUD-панели — прячем так же.
    // require=0: если в этой сборке метод с таким именем/сигнатурой отсутствует — просто пропускаем.
    @Inject(method = "renderArmorBar", at = @At("HEAD"), cancellable = true, require = 0)
    private void eiv2$hideArmor(DrawContext context, int x, int y, CallbackInfo ci) {
        ci.cancel();
    }
}
