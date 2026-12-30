package phobias.mixin;

import net.minecraft.entity.Entity;
import net.minecraft.entity.damage.DamageSource;
import net.minecraft.server.world.ServerWorld;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfoReturnable;
import phobias.PhobiaManager;

// Entity.damage(ServerWorld, DamageSource, float) - intermediary method_64397
@Mixin(Entity.class)
public class EntityDamageMixin {
    @Inject(method = "method_64397(Lnet/minecraft/class_3218;Lnet/minecraft/class_1282;F)Z",
            at = @At("HEAD"), cancellable = true)
    private void phobias$necrophobia(ServerWorld world, DamageSource source, float amount,
                                     CallbackInfoReturnable<Boolean> cir) {
        Entity self = (Entity) (Object) this;
        if (PhobiaManager.shouldDoubleDamage(self, source)) {
            boolean result = PhobiaManager.applyDoubledDamage(self, world, source, amount);
            cir.setReturnValue(Boolean.valueOf(result));
            cir.cancel();
        }
    }
}
