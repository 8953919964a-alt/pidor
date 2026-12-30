package eiv2.spawn;

import net.fabricmc.api.ClientModInitializer;
import net.minecraft.client.MinecraftClient;
import net.fabricmc.fabric.api.client.event.lifecycle.v1.ClientTickEvents;
import net.fabricmc.fabric.api.client.keybinding.v1.KeyBindingHelper;
import net.fabricmc.fabric.api.client.rendering.v1.EntityRendererRegistry;
import net.fabricmc.fabric.api.client.rendering.v1.HudRenderCallback;
import net.minecraft.client.option.KeyBinding;
import net.minecraft.client.render.entity.VillagerEntityRenderer;
import net.minecraft.client.util.InputUtil;
import net.minecraft.util.math.Vec3d;
import org.lwjgl.glfw.GLFW;

/** Клиент: рендер жителей, дэш на F (ванилла-свап рук на F убран), кастомный HUD. */
public class Eiv2SpawnClient implements ClientModInitializer {
    public static KeyBinding dashKey;
    private static boolean swapUnbound = false;
    /** Тик клиента (player.age) последнего дэша — для индикатора кулдауна в HUD. */
    public static volatile long lastDashClientTick = -10000;

    @Override
    public void onInitializeClient() {
        EntityRendererRegistry.register(ModEntities.NPC, VillagerEntityRenderer::new);
        dashKey = KeyBindingHelper.registerKeyBinding(
                new KeyBinding("key.eiv2spawn.dash", InputUtil.Type.KEYSYM, GLFW.GLFW_KEY_F, "category.eiv2spawn"));
        // без открытого экрана рисует обычный HUD-колбэк; поверх экранов — HudTopMixin
        HudRenderCallback.EVENT.register((ctx, tick) -> {
            if (MinecraftClient.getInstance().currentScreen == null) AzerusHud.render(ctx, tick);
        });
        ClientTickEvents.END_CLIENT_TICK.register(client -> {
            if (!swapUnbound && client.options != null) {
                // F больше не меняет руки: эту клавишу занимает дэш
                client.options.swapHandsKey.setBoundKey(InputUtil.UNKNOWN_KEY);
                KeyBinding.updateKeysByCode();
                swapUnbound = true;
            }
            if (client.player == null || client.world == null) return;
            while (dashKey.wasPressed()) {
                if (client.currentScreen == null && client.player.age - lastDashClientTick >= 40) {
                    lastDashClientTick = client.player.age;
                    // мгновенный рывок на клиенте; сервер подтверждает той же командой /eiv2dash
                    var p = client.player;
                    Vec3d look = p.getRotationVec(1.0f);
                    Vec3d horiz = new Vec3d(look.x, 0, look.z);
                    if (horiz.lengthSquared() < 1e-6) horiz = Vec3d.fromPolar(0, p.getYaw());
                    horiz = horiz.normalize();
                    double newY = p.isOnGround() ? 0.42 : Math.max(p.getVelocity().y, 0.22);
                    p.setVelocity(horiz.x * 1.9, newY, horiz.z * 1.9);
                    p.velocityModified = true;
                    p.fallDistance = 0F;
                    if (p.networkHandler != null) {
                        p.networkHandler.sendChatCommand("eiv2dash");
                    }
                }
            }
        });
    }
}
