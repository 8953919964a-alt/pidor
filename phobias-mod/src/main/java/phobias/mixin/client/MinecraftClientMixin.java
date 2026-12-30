package phobias.mixin.client;

import net.minecraft.client.MinecraftClient;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;
import phobias.client.PhobiasClient;

// MinecraftClient.tick() - intermediary method_1574
@Mixin(MinecraftClient.class)
public class MinecraftClientMixin {
    @Inject(method = "method_1574()V", at = @At("TAIL"))
    private void phobias$onTick(CallbackInfo ci) {
        PhobiasClient.onClientTick();
    }
}
