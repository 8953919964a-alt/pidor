package eiv2.spawn;

import net.minecraft.entity.EntityType;
import net.minecraft.entity.SpawnGroup;
import net.minecraft.registry.Registries;
import net.minecraft.registry.Registry;
import net.minecraft.registry.RegistryKey;
import net.minecraft.registry.RegistryKeys;
import net.minecraft.util.Identifier;

/** Типы сущностей мода. */
public final class ModEntities {
    private static final Identifier NPC_ID = Identifier.of("eiv2", "npc");

    /** Кастомный житель-NPC Эйвара II (роли elder/merchant/... задаёт NpcManager). */
    public static final EntityType<Eiv2NpcEntity> NPC = Registry.register(
            Registries.ENTITY_TYPE, NPC_ID,
            EntityType.Builder.create(Eiv2NpcEntity::new, SpawnGroup.MISC)
                    .dimensions(0.6f, 1.95f)
                    .build(RegistryKey.of(RegistryKeys.ENTITY_TYPE, NPC_ID)));

    private ModEntities() {
    }

    /** Триггерит загрузку класса (регистрация типа полем выше). */
    public static void register() {
    }
}
