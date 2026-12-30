package phobias.mixin;

import net.minecraft.entity.LivingEntity;
import net.minecraft.item.Item;
import net.minecraft.item.ItemStack;
import net.minecraft.server.network.ServerPlayerEntity;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfoReturnable;
import phobias.Phobia;
import phobias.PhobiaManager;

// Item.getMaxUseTime(ItemStack, LivingEntity) - intermediary method_7881
@Mixin(Item.class)
public class ItemMaxUseMixin {
    @Inject(method = "method_7881(Lnet/minecraft/class_1799;Lnet/minecraft/class_1309;)I",
            at = @At("RETURN"), cancellable = true)
    private void phobias$sitophobia(ItemStack stack, LivingEntity user, CallbackInfoReturnable<Integer> cir) {
        if (user instanceof ServerPlayerEntity) {
            ServerPlayerEntity p = (ServerPlayerEntity) user;
            if (PhobiaManager.has(p, Phobia.SITOPHOBIA)) {
                int orig = cir.getReturnValue().intValue();
                if (orig > 1) {
                    cir.setReturnValue(Integer.valueOf(orig * 2));
                }
            }
        }
    }
}
