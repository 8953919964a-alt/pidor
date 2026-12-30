package phobias;

import net.fabricmc.api.ModInitializer;

/**
 * Phobias for Minecraft 1.21.4 (Fabric), recreated after the OddSense mod.
 * Server/common entrypoint. The client entrypoint lives in phobias.client.
 */
public class PhobiasMod implements ModInitializer {
    public static final String MOD_ID = "phobias";

    @Override
    public void onInitialize() {
        PhobiaManager.load();
        PhobiaManager.log("Phobias mod initialized (30 phobias, default timer 5 minutes).");
    }
}
