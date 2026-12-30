package eiv2.spawn;

import net.fabricmc.api.ClientModInitializer;
import net.fabricmc.fabric.api.client.rendering.v1.EntityRendererRegistry;
import net.minecraft.client.render.entity.VillagerEntityRenderer;

/** Клиентская часть: рендер кастомных жителей ванильным рендером жителя. */
public class Eiv2SpawnClient implements ClientModInitializer {
    @Override
    public void onInitializeClient() {
        EntityRendererRegistry.register(ModEntities.NPC, VillagerEntityRenderer::new);
    }
}
