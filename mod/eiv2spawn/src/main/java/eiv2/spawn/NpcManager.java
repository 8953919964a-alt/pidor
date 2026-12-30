package eiv2.spawn;

import net.minecraft.entity.Entity;
import net.minecraft.entity.EntityType;
import net.minecraft.entity.EquipmentSlot;
import net.minecraft.entity.SpawnReason;
import net.minecraft.entity.vehicle.ChestMinecartEntity;
import net.minecraft.inventory.Inventory;
import net.minecraft.item.ItemStack;
import net.minecraft.item.Items;
import net.minecraft.nbt.NbtCompound;
import net.minecraft.nbt.NbtList;
import net.minecraft.screen.GenericContainerScreenHandler;
import net.minecraft.screen.SimpleNamedScreenHandlerFactory;
import net.minecraft.server.MinecraftServer;
import net.minecraft.server.network.ServerPlayerEntity;
import net.minecraft.server.world.ServerWorld;
import net.minecraft.text.Text;
import net.minecraft.util.Formatting;
import net.minecraft.util.math.Vec3d;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * NPC Эйвара II живут в моде: кастомные жители (eiv2:npc), ровно по одному на роль,
 * стоят на точках площади. ПКМ по жителю открывает GUI одним кликом.
 *
 * Данные GUI по-прежнему рисует датапак в инвентарь невидимой вагонетки
 * (тег e2_gui_<role>): мод только открывает этот инвентарь стандартным экраном,
 * поэтому вся логика меню/кликов/экономики датапака работает без изменений.
 * Вагонетку игрок больше не открывает и не видит (она Invisible) — клик уходит в жителя.
 */
public class NpcManager {
    private static class Def {
        final String key, name, prof, hint;
        final Formatting color;
        final double x, y, z;

        Def(String key, String name, Formatting color, int x, int y, int z, String prof, String hint) {
            this.key = key;
            this.name = name;
            this.color = color;
            this.x = x;
            this.y = y;
            this.z = z;
            this.prof = prof;
            this.hint = hint;
        }
    }

    // те же точки/профессии/имена, что были в датапаке (NPCS в gen_eiv2.py)
    private static final Def[] DEFS = {
            new Def("elder", "Старейшина Ульрик", Formatting.GOLD, 988, 70, 178, "librarian", "квесты"),
            new Def("merchant", "Торговка Ярина", Formatting.AQUA, 996, 70, 174, "farmer", "лавка"),
            new Def("trainer", "Наставник Олаф", Formatting.GREEN, 991, 70, 186, "weaponsmith", "класс"),
            new Def("smith", "Кузнец Дурин", Formatting.RED, 984, 70, 171, "armorer", "заточка"),
            new Def("crafter", "Алхимик Ремиус", Formatting.LIGHT_PURPLE, 1000, 70, 182, "cleric", "крафты"),
            new Def("archivist", "Архивариус Таль", Formatting.YELLOW, 984, 70, 189, "librarian", "база мобов и боссов"),
    };

    private static int tickCounter = 0;

    public static void reset() {
        tickCounter = 0;
    }

    public static void onServerTick(MinecraftServer server) {
        ServerWorld world = server.getOverworld();
        if (world == null) return;
        tickCounter++;
        if (tickCounter % 20 != 0) return;
        try {
            ensure(world);
        } catch (Throwable ex) {
            Eiv2Spawn.LOGGER.error("EIV2Spawn: NPC ensure error", ex);
        }
    }

    private static Def defByKey(String key) {
        for (Def d : DEFS) if (d.key.equals(key)) return d;
        return null;
    }

    private static String roleOf(Eiv2NpcEntity npc) {
        if (npc.role != null && !npc.role.isEmpty()) return npc.role;
        for (Def d : DEFS) if (npc.getCommandTags().contains("e2_" + d.key)) return d.key;
        return null;
    }

    /** Легаси-сущности старых версий в сохранённых мирах: тела-зомби-жители, хитбоксы, тексты. */
    private static boolean isLegacy(Entity e) {
        var tags = e.getCommandTags();
        if (e.getType() == EntityType.INTERACTION) {
            for (String t : tags) if (t.startsWith("e2_hit_")) return true;
            return false;
        }
        if (e.getType() == EntityType.TEXT_DISPLAY && tags.contains("e2_npc_text")) return true;
        return !(e instanceof Eiv2NpcEntity) && tags.contains("e2_npc");
    }

    private static void ensure(ServerWorld world) {
        Map<String, List<Eiv2NpcEntity>> byRole = new HashMap<>();
        List<Entity> legacy = new ArrayList<>();
        for (Entity e : world.iterateEntities()) {
            if (e instanceof Eiv2NpcEntity npc) {
                String role = roleOf(npc);
                if (role != null) byRole.computeIfAbsent(role, k -> new ArrayList<>()).add(npc);
            } else if (isLegacy(e)) {
                legacy.add(e);
            }
        }
        for (Entity e : legacy) e.discard();

        for (Def d : DEFS) {
            List<Eiv2NpcEntity> list = byRole.getOrDefault(d.key, List.of());
            if (list.isEmpty()) {
                // не спавним в выгруженный чанк: если игроки есть и все далеко — NPC там уже есть, просто не загружен
                if (!farFromAllPlayers(world, d)) spawnNpc(world, d);
                continue;
            }
            Eiv2NpcEntity keeper = null;
            double best = Double.MAX_VALUE;
            for (Eiv2NpcEntity n : list) {
                double dx = n.getX() - d.x, dz = n.getZ() - d.z;
                double dd = dx * dx + dz * dz;
                if (dd < best) {
                    best = dd;
                    keeper = n;
                }
            }
            for (Eiv2NpcEntity n : list) if (n != keeper) n.discard();
            if (keeper != null) pin(keeper, d);
        }
    }

    private static boolean farFromAllPlayers(ServerWorld world, Def d) {
        var players = world.getPlayers(p -> true);
        if (players.isEmpty()) return false;
        for (var p : players) {
            double dx = p.getX() - d.x, dy = p.getY() - d.y, dz = p.getZ() - d.z;
            if (dx * dx + dy * dy + dz * dz <= 96.0 * 96.0) return false;
        }
        return true;
    }

    private static void pin(Eiv2NpcEntity npc, Def d) {
        double dx = npc.getX() - d.x, dy = npc.getY() - d.y, dz = npc.getZ() - d.z;
        if (dx * dx + dz * dz > 2.25 || Math.abs(dy) > 1.5) {
            npc.setPosition(d.x, d.y, d.z);
            npc.setVelocity(Vec3d.ZERO);
            npc.fallDistance = 0F;
            npc.setYaw(180F);
            npc.setHeadYaw(180F);
            npc.setPitch(0F);
        }
    }

    private static void spawnNpc(ServerWorld world, Def d) {
        Entity ent = ModEntities.NPC.create(world, SpawnReason.COMMAND);
        if (!(ent instanceof Eiv2NpcEntity npc)) return;
        npc.role = d.key;
        // профессия/пустые сделки — тем же NBT, что раньше писал датапак summon'ом
        NbtCompound nbt = new NbtCompound();
        nbt.putBoolean("PersistenceRequired", true);
        NbtCompound vd = new NbtCompound();
        vd.putString("type", "minecraft:plains");
        vd.putString("profession", "minecraft:" + d.prof);
        vd.putInt("level", 5);
        nbt.put("VillagerData", vd);
        NbtCompound offers = new NbtCompound();
        offers.put("Recipes", new NbtList());
        nbt.put("Offers", offers);
        npc.readNbt(nbt);
        npc.role = d.key;

        npc.setPosition(d.x, d.y, d.z);
        npc.setYaw(180F);
        npc.setHeadYaw(180F);
        npc.setPitch(0F);
        npc.setSilent(true);
        npc.setInvulnerable(true);
        npc.addCommandTag("e2_npc");
        npc.addCommandTag("e2_" + d.key);
        npc.addCommandTag("e2_v14");
        Text name = Text.literal(d.name).formatted(d.color, Formatting.BOLD)
                .append(Text.literal(" — ПКМ: " + d.hint).formatted(Formatting.GRAY));
        npc.setCustomName(name);
        npc.setCustomNameVisible(true);
        npc.equipStack(EquipmentSlot.HEAD, new ItemStack(Items.LEATHER_HELMET));
        if (world.spawnEntity(npc)) {
            Eiv2Spawn.LOGGER.info("EIV2Spawn: NPC spawned " + d.key + " at " + d.x + " " + d.y + " " + d.z);
        }
    }

    /** Открытие GUI по ПКМ: датапак гарантирует вагонетку и рисует меню, мод открывает экран. */
    public static void openGui(ServerWorld world, ServerPlayerEntity player, Eiv2NpcEntity npc) {
        try {
            String role = roleOf(npc);
            if (role == null) return;
            Def d = defByKey(role);
            Eiv2Spawn.runSilent(world.getServer(),
                    "execute as @e[uuid=" + player.getUuid() + "] run function eiv2:npc_" + role);

            ChestMinecartEntity cart = null;
            List<ChestMinecartEntity> carts = new ArrayList<>();
            for (Entity e : world.iterateEntities()) {
                if (e instanceof ChestMinecartEntity c && c.getCommandTags().contains("e2_gui_" + role)) carts.add(c);
            }
            double best = Double.MAX_VALUE;
            for (ChestMinecartEntity c : carts) {
                double dx = c.getX() - npc.getX(), dy = c.getY() - npc.getY(), dz = c.getZ() - npc.getZ();
                double dd = dx * dx + dy * dy + dz * dz;
                if (dd < best) {
                    best = dd;
                    cart = c;
                }
            }
            for (ChestMinecartEntity c : carts) if (c != cart) c.discard();
            if (cart == null) {
                Eiv2Spawn.LOGGER.warn("EIV2Spawn: no GUI cart for NPC " + role);
                return;
            }
            Inventory inv = cart.getInventory();
            Text title = Text.literal(d != null ? d.name : role)
                    .formatted(d != null ? d.color : Formatting.WHITE, Formatting.BOLD);
            player.openHandledScreen(new SimpleNamedScreenHandlerFactory(
                    (syncId, pi, p) -> new GenericContainerScreenHandler(syncId, pi, inv, 3), title));
        } catch (Throwable ex) {
            Eiv2Spawn.LOGGER.error("EIV2Spawn: NPC openGui error", ex);
        }
    }
}
