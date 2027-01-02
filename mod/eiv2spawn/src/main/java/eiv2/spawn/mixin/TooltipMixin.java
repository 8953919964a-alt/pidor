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

/** v72/v88: кастомная тултип-карточка предметов Эйвары. Ванильный тултип гасим на HEAD,
 *  саму карточку рисуем в TAIL render — последним, после слотов: на этапе
 *  drawMouseoverTooltip иконки инвентаря оказываются поверх текста карточки. */
@Mixin(HandledScreen.class)
public abstract class TooltipMixin {
    @Shadow
    protected Slot focusedSlot;

    @Inject(method = "drawMouseoverTooltip", at = @At("HEAD"), cancellable = true)
    private void eiv2$cancelVanilla(DrawContext context, int mouseX, int mouseY, CallbackInfo ci) {
        try {
            Slot s = this.focusedSlot;
            if (s != null && s.hasStack() && TooltipCard.isOur(s.getStack())) {
                ci.cancel();
            }
        } catch (Throwable ignored) {
        }
    }

    @Inject(method = "render", at = @At("TAIL"), require = 0)
    private void eiv2$card(DrawContext context, int mouseX, int mouseY, float delta, CallbackInfo ci) {
        try {
            Slot s = this.focusedSlot;
            if (s == null || !s.hasStack()) return;
            var cursor = ((HandledScreenAccessor) (Object) this).getHandler().getCursorStack();
            TooltipCard.tryDraw(context, s.getStack(), cursor, mouseX, mouseY);
        } catch (Throwable ignored) {
        }
    }
}
