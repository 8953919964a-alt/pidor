package phobias.mixin;

import net.minecraft.server.command.CommandManager;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;
import phobias.PhobiaCommands;

// CommandManager.<init>(RegistrationEnvironment, CommandRegistryAccess) TAIL
@Mixin(CommandManager.class)
public class CommandManagerMixin {
    @Inject(method = "<init>(Lnet/minecraft/class_2170$class_5364;Lnet/minecraft/class_7157;)V", at = @At("TAIL"))
    private void phobias$register(CallbackInfo ci) {
        try {
            PhobiaCommands.register(((CommandManager) (Object) this).getDispatcher());
        } catch (Exception e) {
            System.out.println("[Phobias] Failed to register commands: " + e);
        }
    }
}
