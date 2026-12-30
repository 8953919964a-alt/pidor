package eiv2.spawn;

import net.minecraft.entity.EntityType;
import net.minecraft.entity.SpawnGroup;
import net.minecraft.registry.Registries;
import net.minecraft.registry.Registry;
import net.minecraft.util.Identifier;

/** Типы сущностей мода. */
public final class ModEntities {
    /** Кастомный житель-NPC Эйвара II (роли elder/merchant/... задаёт NpcManager). */
    public static final EntityType<Eiv2NpcEntity> NPC = Registry.register(
            Registries.ENTITY_TYPE, Identifier.of("eiv2", "npc"),
            EntityType.Builder.create(Eiv2NpcEntity::new, SpawnGroup.MISC)
                    .dimensions(0.6f, 1.95f).build());

    private ModEntities() {
    }

    /** Триггерит загрузку класса (регистрация типа полем выше). */
    public static void register() {
    }
}
