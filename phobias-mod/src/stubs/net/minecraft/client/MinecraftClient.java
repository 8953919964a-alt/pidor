package net.minecraft.client;

import net.minecraft.client.font.TextRenderer;
import net.minecraft.client.network.ClientPlayerEntity;

/** Compile-only stub (client classes are absent from the server jar). */
public class MinecraftClient {
    public ClientPlayerEntity player;
    public TextRenderer textRenderer;

    public static MinecraftClient getInstance() {
        return null;
    }

    public void tick() {
    }
}
