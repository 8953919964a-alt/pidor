package eiv2.spawn.mixin;

import eiv2.spawn.TooltipCard;
import net.minecraft.client.gui.DrawContext;
import net.minecraft.client.gui.screen.ingame.HandledScreen;
import net.minecraft.screen.slot.Slot;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.Shadow;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;

/** v72: кастомная тултип-карточка для предметов Эйвары вместо ванильной коробки. */
@Mixin(HandledScreen.class)
public abstract class TooltipMixin {
    @Shadow
    protected Slot focusedSlot;

    @Inject(method = "drawMouseoverTooltip", at = @At("HEAD"), cancellable = true)
    private void eiv2$card(DrawContext context, int mouseX, int mouseY, CallbackInfo ci) {
        try {
            Slot s = this.focusedSlot;
            if (s != null && s.hasStack()) {
                var cursor = ((HandledScreenAccessor) (Object) this).getHandler().getCursorStack();
                if (TooltipCard.tryDraw(context, s.getStack(), cursor, mouseX, mouseY)) {
                    ci.cancel();
                }
            }
        } catch (Throwable ignored) {
        }
    }
}
