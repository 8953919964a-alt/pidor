package phobias.mixin;

import net.minecraft.server.MinecraftServer;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;
import phobias.PhobiaManager;

import java.util.function.BooleanSupplier;

// MinecraftServer.tick(BooleanSupplier) - intermediary method_3748
@Mixin(MinecraftServer.class)
public class MinecraftServerMixin {
    @Inject(method = "method_3748(Ljava/util/function/BooleanSupplier;)V", at = @At("TAIL"))
    private void phobias$onTick(BooleanSupplier supplier, CallbackInfo ci) {
        PhobiaManager.onServerTick((MinecraftServer) (Object) this);
    }
}
