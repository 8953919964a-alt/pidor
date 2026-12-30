package phobias.mixin.client;

import net.minecraft.client.gui.hud.ChatHud;
import net.minecraft.text.Text;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;
import phobias.PhobiaManager;
import phobias.client.PhobiasClient;

// ChatHud.addMessage(Text) - intermediary method_1812
@Mixin(ChatHud.class)
public class ChatHudMixin {
    @Inject(method = "method_1812(Lnet/minecraft/class_2561;)V", at = @At("HEAD"), cancellable = true)
    private void phobias$onMessage(Text message, CallbackInfo ci) {
        String s = message.getString();
        if (s != null && s.startsWith(PhobiaManager.MARKER)) {
            PhobiasClient.setPhobiaIds(s.substring(PhobiaManager.MARKER.length()));
            ci.cancel();
        }
    }
}
