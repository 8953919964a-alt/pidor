package eiv2.spawn.mixin;

import net.minecraft.screen.ScreenHandler;
import net.minecraft.screen.slot.Slot;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.gen.Accessor;

/** Доступ к полям HandledScreen для InventorySharpenMixin и подсказки шанса. */
@Mixin(net.minecraft.client.gui.screen.ingame.HandledScreen.class)
public interface HandledScreenAccessor {
    @Accessor("handler")
    ScreenHandler getHandler();

    @Accessor("focusedSlot")
    Slot getFocusedSlot();
}
