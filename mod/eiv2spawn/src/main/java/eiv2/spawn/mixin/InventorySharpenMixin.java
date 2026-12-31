package eiv2.spawn.mixin;

import eiv2.spawn.Sharpen;
import net.minecraft.client.MinecraftClient;
import net.minecraft.client.gui.screen.ingame.HandledScreen;
import net.minecraft.client.gui.screen.ingame.InventoryScreen;
import net.minecraft.item.ItemStack;
import net.minecraft.screen.slot.Slot;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfoReturnable;

/**
 * Заточка кликом в инвентаре: звезда поднята на курсор — ЛКМ по вещи Эйвары
 * запускает /eiv2sharpen gui вместо ванильного свапа. Работает только в инвентаре;
 * вся проверка/математика — на сервере (Sharpen).
 */
@Mixin(HandledScreen.class)
public abstract class InventorySharpenMixin {

    @Inject(method = "mouseClicked", at = @At("HEAD"), cancellable = true)
    private void eiv2$sharpenClick(double mouseX, double mouseY, int button, CallbackInfoReturnable<Boolean> cir) {
        try {
            if (button != 0) return;
            if (!((Object) this instanceof InventoryScreen)) return;
            MinecraftClient client = MinecraftClient.getInstance();
            if (client.player == null || client.player.networkHandler == null) return;
            HandledScreenAccessor acc = (HandledScreenAccessor) (Object) this;
            Slot slot = acc.getFocusedSlot();
            if (slot == null) return;
            int kind = Sharpen.starKind(acc.getHandler().getCursorStack());
            if (kind < 0) return;
            ItemStack target = slot.getStack();
            if (target == null || target.isEmpty() || !Sharpen.isEnhanceable(target)) return;
            client.player.networkHandler.sendChatCommand("eiv2sharpen gui " + slot.id + " " + kind);
            cir.setReturnValue(true);
        } catch (Throwable ignored) {
        }
    }
}
