package eiv2.spawn;

import net.minecraft.component.DataComponentTypes;
import net.minecraft.component.type.LoreComponent;
import net.minecraft.component.type.NbtComponent;
import net.minecraft.entity.Entity;
import net.minecraft.entity.EntityType;
import net.minecraft.entity.EquipmentSlot;
import net.minecraft.entity.SpawnReason;
import net.minecraft.entity.passive.VillagerEntity;
import net.minecraft.inventory.SimpleInventory;
import net.minecraft.item.ItemStack;
import net.minecraft.item.Items;
import net.minecraft.nbt.NbtCompound;
import net.minecraft.nbt.StringNbtReader;
import com.mojang.brigadier.StringReader;
import net.minecraft.registry.Registries;
import net.minecraft.screen.GenericContainerScreenHandler;
import net.minecraft.screen.SimpleNamedScreenHandlerFactory;
import net.minecraft.screen.slot.SlotActionType;
import net.minecraft.server.MinecraftServer;
import net.minecraft.server.network.ServerPlayerEntity;
import net.minecraft.server.world.ServerWorld;
import net.minecraft.text.Text;
import net.minecraft.util.Formatting;
import net.minecraft.util.Identifier;
import net.minecraft.util.math.Vec3d;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.UUID;

/**
 * NPC Эйвара II живут в моде: кастомные жители (eiv2:npc), ровно по одному на роль.
 * ПКМ по жителю открывает GUI. Вагонеток больше нет вообще:
 * датапак рисует меню в storage e2:gui (dirty + items[27] в NBT),
 * мод читает оттуда предметы в свой SimpleInventory и открывает экран.
 * После действий игрока датапак перерисовывает storage и ставит dirty=1 —
 * мод подхватывает и обновляет открытый экран.
 */
public class NpcManager {
    private static final Identifier GUI_STORAGE = Identifier.of("e2", "gui");

    private static class Def {
        final String key, name, prof, hint;
        final Formatting color;
        final int roleId;
        final double x, y, z;

        Def(String key, String name, Formatting color, int roleId, int x, int y, int z, String prof, String hint) {
            this.key = key;
            this.name = name;
            this.color = color;
            this.roleId = roleId;
            this.x = x;
            this.y = y;
            this.z = z;
            this.prof = prof;
            this.hint = hint;
        }
    }

    // те же точки/профессии/имена, что были в датапаке (NPCS в gen_eiv2.py)
    private static final Def[] DEFS = {
            new Def("elder", "Старейшина Ульрик", Formatting.GOLD, 1, 988, 70, 178, "librarian", "квесты"),
            new Def("merchant", "Торговка Ярина", Formatting.AQUA, 2, 996, 70, 174, "farmer", "лавка"),
            new Def("trainer", "Наставник Олаф", Formatting.GREEN, 3, 991, 70, 186, "weaponsmith", "класс"),
            new Def("smith", "Кузнец Дурин", Formatting.RED, 4, 984, 70, 171, "armorer", "заточка"),
            new Def("crafter", "Алхимик Ремиус", Formatting.LIGHT_PURPLE, 5, 1000, 70, 182, "cleric", "крафты"),
            new Def("archivist", "Архивариус Таль", Formatting.YELLOW, 6, 984, 70, 189, "librarian", "база мобов и боссов"),
            // v84: вводный сюжетный NPC в доме у площади
            new Def("lorekeeper", "Сказительница Млада", Formatting.DARK_AQUA, 7, 1005, 71, 168, "librarian", "сказка о мире"),
    };

    private static int tickCounter = 0;
    /** Открытые GUI-сессии: игрок -> инвентарь экрана (живёт только в моде). */
    private static final Map<UUID, SimpleInventory> SESSIONS = new HashMap<>();
    private static final Map<UUID, Integer> SESSION_ROLES = new HashMap<>();
    /** v73: последний маркер квеста по NPC (UUID -> ""/"!"/"?"), чтобы не спамить именами. */
    private static final Map<UUID, String> MARKERS = new HashMap<>();
    /** Последняя ошибка спавна NPC (для /eiv2spawn list). */
    public static volatile String lastSpawnError = "";

    public static void reset() {
        tickCounter = 0;
        SESSIONS.clear();
        SESSION_ROLES.clear();
        PAGES.clear();
        ARCHSEL.clear();
    }

    /** v82: при входе/респавне выбрасываем старых NPC (тела из сейва могли не попасть клиенту
     *  при загрузке чанков до входа) — периодический ensure заспавнит свежих в течение секунды,
     *  когда клиент уже трекает сущности. */
    public static void ensureNow(MinecraftServer server) {
        try {
            ServerWorld world = server.getOverworld();
            if (world != null) {
                List<Entity> all = new ArrayList<>();
                for (Entity e : world.iterateEntities()) all.add(e);
                int n = 0;
                for (Entity e : all) {
                    // v84: выбрасываем и старые кастомные тела, и ванильных хранителей (свежие появятся за <=1с)
                    if (e instanceof Eiv2NpcEntity
                            || (e.getType() == EntityType.VILLAGER && e.getCommandTags().contains("e2_npc"))) { e.discard(); n++; }
                }
                Eiv2Spawn.LOGGER.info("EIV2Spawn: discarded {} existing NPCs on join, fresh spawn follows", n);
            }
        } catch (Throwable ex) {
            Eiv2Spawn.LOGGER.error("EIV2Spawn: ensureNow error", ex);
        }
    }

    public static void onServerTick(MinecraftServer server) {
        ServerWorld world = server.getOverworld();
        if (world == null) return;
        try {
            pollGui(world);
        } catch (Throwable ex) {
            Eiv2Spawn.LOGGER.error("EIV2Spawn: NPC gui poll error", ex);
        }
        tickCounter++;
        if (tickCounter % 20 != 0) return;
        try {
            ensure(world);
        } catch (Throwable ex) {
            Eiv2Spawn.LOGGER.error("EIV2Spawn: NPC ensure error", ex);
        }
        try {
            updateQuestMarkers(server, world);
        } catch (Throwable ex) {
            Eiv2Spawn.LOGGER.error("EIV2Spawn: quest markers error", ex);
        }
    }

    private static Def defByKey(String key) {
        for (Def d : DEFS) if (d.key.equals(key)) return d;
        return null;
    }

    /** v84: роль — по командному тегу e2_<role> (NPC теперь ванильные жители). */
    private static String roleOf(Entity e) {
        var tags = e.getCommandTags();
        for (Def d : DEFS) if (tags.contains("e2_" + d.key)) return d.key;
        return null;
    }

    /** v73: маркеры квестов Cristalix-стиля — «!» есть квест, «?» можно сдать. По ближайшему игроку. */
    private static void updateQuestMarkers(MinecraftServer server, ServerWorld world) {
        for (Entity e : world.iterateEntities()) {
            if (!(e instanceof VillagerEntity npc) || npc instanceof Eiv2NpcEntity) continue;
            if (!npc.getCommandTags().contains("e2_npc")) continue;
            String role = roleOf(npc);
            if (!"elder".equals(role) && !"trainer".equals(role) && !"lorekeeper".equals(role)) continue;
            Def d = defByKey(role);
            if (d == null) continue;
            String mark = questMarker(server, npc, role);
            if (mark.equals(MARKERS.getOrDefault(npc.getUuid(), ""))) continue;
            MARKERS.put(npc.getUuid(), mark);
            Text name = Text.literal(d.name).formatted(d.color, Formatting.BOLD)
                    .append(Text.literal(" — ПКМ: " + d.hint).formatted(Formatting.GRAY));
            if (mark.equals("!")) {
                name = name.copy().append(Text.literal(" !").formatted(Formatting.GOLD, Formatting.BOLD));
            } else if (mark.equals("?")) {
                name = name.copy().append(Text.literal(" ?").formatted(Formatting.YELLOW, Formatting.BOLD));
            }
            npc.setCustomName(name);
            npc.setCustomNameVisible(true);
        }
    }

    private static String questMarker(MinecraftServer server, Entity npc, String role) {
        ServerPlayerEntity best = null;
        double bd = Double.MAX_VALUE;
        for (ServerPlayerEntity p : server.getPlayerManager().getPlayerList()) {
            double dd = p.squaredDistanceTo(npc);
            if (dd < bd) {
                bd = dd;
                best = p;
            }
        }
        if (best == null) return "";
        if ("trainer".equals(role)) {
            return PlayerStats.getScore(server, best, "e2_cls") == 0 ? "!" : "";
        }
        if ("lorekeeper".equals(role)) {
            return PlayerStats.getScore(server, best, "e2_intro") < 3 ? "!" : "";
        }
        int stage = PlayerStats.getScore(server, best, "e2_qstage");
        switch (stage) {
            case 0:
            case 2:
            case 7:
                return "!";
            case 21:
                return countServerItem(best, "bay_flower") >= 8 ? "?" : "";
            default: {
                int prog = PlayerStats.getScore(server, best, "e2_qprog");
                int need = PlayerStats.getScore(server, best, "e2_qneed");
                return (need > 0 && prog >= need) ? "?" : "";
            }
        }
    }

    private static int countServerItem(ServerPlayerEntity p, String iid) {
        int n = 0;
        var inv = p.getInventory();
        for (int i = 0; i < 36; i++) {
            ItemStack s = inv.getStack(i);
            if (s.isEmpty()) continue;
            if (iid.equals(Sharpen.customData(s).getString("e2_item"))) n += s.getCount();
        }
        return n;
    }

    /** Легаси-сущности старых версий в сохранённых мирах: тела-зомби-жители, хитбоксы, тексты, вагонетки.
     *  v84: кастомный тип eiv2:npc у игрока не отрисовывался — его тела тоже легаси, долой. */
    private static boolean isLegacy(Entity e) {
        var tags = e.getCommandTags();
        if (e instanceof Eiv2NpcEntity) return true;
        if (e.getType() == EntityType.CHEST_MINECART) {
            for (String t : tags) if (t.startsWith("e2_gui")) return true;
            return false;
        }
        if (e.getType() == EntityType.INTERACTION) {
            for (String t : tags) if (t.startsWith("e2_hit_")) return true;
            return false;
        }
        if (e.getType() == EntityType.TEXT_DISPLAY && tags.contains("e2_npc_text")) return true;
        // наши ванильные жители (живой тип, тег e2_npc + роль) — не легаси, это и есть NPC
        if (e.getType() == EntityType.VILLAGER && tags.contains("e2_npc") && roleOf(e) != null) return false;
        return tags.contains("e2_npc");
    }

    private static void ensure(ServerWorld world) {
        Map<String, List<VillagerEntity>> byRole = new HashMap<>();
        List<Entity> legacy = new ArrayList<>();
        for (Entity e : world.iterateEntities()) {
            if (e instanceof VillagerEntity && !(e instanceof Eiv2NpcEntity)
                    && e.getType() == EntityType.VILLAGER && e.getCommandTags().contains("e2_npc")) {
                String role = roleOf(e);
                if (role != null) byRole.computeIfAbsent(role, k -> new ArrayList<>()).add((VillagerEntity) e);
            } else if (isLegacy(e)) {
                legacy.add(e);
            }
        }
        for (Entity e : legacy) e.discard();

        for (Def d : DEFS) {
            List<VillagerEntity> list = byRole.getOrDefault(d.key, List.of());
            if (list.isEmpty()) {
                // не спавним в выгруженный чанк: если игроки есть и все далеко — NPC там уже есть, просто не загружен
                if (!farFromAllPlayers(world, d)) spawnNpc(world, d);
                continue;
            }
            VillagerEntity keeper = null;
            double best = Double.MAX_VALUE;
            for (VillagerEntity n : list) {
                double dx = n.getX() - d.x, dz = n.getZ() - d.z;
                double dd = dx * dx + dz * dz;
                if (dd < best) {
                    best = dd;
                    keeper = n;
                }
            }
            for (VillagerEntity n : list) if (n != keeper) n.discard();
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

    private static void pin(VillagerEntity npc, Def d) {
        npc.setInvisible(false); // v82: страховка видимости хранителя
        double dx = npc.getX() - d.x, dy = npc.getY() - d.y, dz = npc.getZ() - d.z;
        if (dx * dx + dz * dz > 2.25 || Math.abs(dy) > 3.5) { // v84: порог по Y шире (полы домов на разных уровнях)
            npc.setPosition(d.x, d.y, d.z);
            npc.setVelocity(Vec3d.ZERO);
            npc.fallDistance = 0F;
            npc.setYaw(180F);
            npc.setHeadYaw(180F);
            npc.setPitch(0F);
        }
    }

    /** v84: поверхность у точки NPC в пределах ±2 по Y (полы домов бывают на разных уровнях). */
    private static double surfaceY(ServerWorld world, Def d) {
        int[] offs = {0, 1, -1, 2, -2};
        for (int dy : offs) {
            int y = (int) d.y + dy;
            var feet = new net.minecraft.util.math.BlockPos((int) Math.floor(d.x), y, (int) Math.floor(d.z));
            if (world.getBlockState(feet).isAir() && world.getBlockState(feet.up()).isAir()
                    && !world.getBlockState(feet.down()).isAir()) return y;
        }
        return d.y;
    }

    private static void spawnNpc(ServerWorld world, Def d) {
        try {
            // v84: ванильный житель — кастомный тип eiv2:npc у игрока не отрисовывался
            Entity ent = EntityType.VILLAGER.create(world, SpawnReason.COMMAND);
            if (!(ent instanceof VillagerEntity npc)) {
                lastSpawnError = "create null/non-villager " + d.key;
                Eiv2Spawn.LOGGER.warn("EIV2Spawn: NPC create returned null/non-villager for " + d.key);
                fallbackSummon(world, d);
                return;
            }
            npc.setPosition(d.x, surfaceY(world, d), d.z);
            npc.setYaw(180F);
            npc.setHeadYaw(180F);
            npc.setPitch(0F);
            npc.setSilent(true);
            npc.setInvisible(false); // v82: явно видимый
            npc.setInvulnerable(true);
            npc.setPersistent(); // v78: NPC не деспавнятся
            npc.addCommandTag("e2_npc");
            npc.addCommandTag("e2_" + d.key);
            npc.addCommandTag("e2_v14");
            Text name = Text.literal(d.name).formatted(d.color, Formatting.BOLD)
                    .append(Text.literal(" — ПКМ: " + d.hint).formatted(Formatting.GRAY));
            npc.setCustomName(name);
            npc.setCustomNameVisible(true);
            npc.equipStack(EquipmentSlot.HEAD, new ItemStack(Items.LEATHER_HELMET));
            if (world.spawnEntity(npc)) {
                // профессия и персистентность — тем же NBT, что раньше писал датапак summon'ом
                npc.addCommandTag("e2init");
                Eiv2Spawn.runSilent(world.getServer(),
                        "data merge entity @e[tag=e2init,limit=1] {PersistenceRequired:1b,NoAI:1b,Offers:{Recipes:[]},VillagerData:{type:\"minecraft:plains\",profession:\"minecraft:" + d.prof + "\",level:5}}");
                Eiv2Spawn.runSilent(world.getServer(), "execute as @e[tag=e2init,limit=1] run tag @s remove e2init");
                lastSpawnError = "";
                Eiv2Spawn.LOGGER.info("EIV2Spawn: NPC spawned " + d.key + " at " + d.x + " " + d.y + " " + d.z);
            } else {
                lastSpawnError = "spawnEntity=false " + d.key;
                Eiv2Spawn.LOGGER.warn("EIV2Spawn: NPC spawnEntity=false for " + d.key + " (chunk not loaded?)");
                fallbackSummon(world, d);
            }
        } catch (Throwable ex) {
            lastSpawnError = d.key + ": " + ex;
            Eiv2Spawn.LOGGER.error("EIV2Spawn: NPC spawn failed " + d.key, ex);
            try { fallbackSummon(world, d); } catch (Throwable ignored) { }
        }
    }
    /** Запасной путь: create/spawnEntity не сработали — самар датапачным summon'ом (проверенный путь). */
    private static void fallbackSummon(ServerWorld world, Def d) {
        try {
            String cmd = "summon minecraft:villager " + d.x + " " + d.y + " " + d.z
                    + " {Tags:[\"e2_npc\",\"e2_" + d.key + "\",\"e2_v14\"],PersistenceRequired:1b,Silent:1b,Invulnerable:1b,NoAI:1b,CustomNameVisible:1b,"
                    + "CustomName:'{\"text\":\"" + d.name + " — ПКМ: " + d.hint + "\",\"color\":\"" + d.color.getName() + "\",\"bold\":true}',"
                    + "VillagerData:{type:\"minecraft:plains\",profession:\"minecraft:" + d.prof + "\",level:5},Offers:{Recipes:[]},"
                    + "ArmorItems:[{},{},{},{id:\"minecraft:leather_helmet\",count:1}]}";
            Eiv2Spawn.runSilent(world.getServer(), cmd);
            lastSpawnError = "fallback summon " + d.key;
            Eiv2Spawn.LOGGER.info("EIV2Spawn: NPC fallback summon " + d.key);
        } catch (Throwable ex) {
            lastSpawnError = "fallback " + d.key + ": " + ex;
        }
    }

    /** Диагностика: спавнит одного NPC перед игроком и возвращает пошаговый результат. */
    public static String debugSpawn(ServerWorld world, ServerPlayerEntity player) {
        try {
            Entity ent = EntityType.VILLAGER.create(world, SpawnReason.COMMAND);
            if (ent == null) { lastSpawnError = "debug create=null"; return "create=null"; }
            if (!(ent instanceof VillagerEntity npc)) { lastSpawnError = "debug wrong type"; return "wrong type: " + ent.getType(); }
            npc.setPersistent();
            double rad = Math.toRadians(player.getYaw());
            double x = player.getX() - Math.sin(rad) * 2.5;
            double z = player.getZ() + Math.cos(rad) * 2.5;
            npc.setPosition(x, player.getY(), z);
            npc.setYaw(player.getYaw() + 180F);
            npc.setHeadYaw(player.getYaw() + 180F);
            npc.setPitch(0F);
            npc.setSilent(true);
            npc.setInvulnerable(true);
            npc.addCommandTag("e2_npc");
            npc.addCommandTag("e2_elder");
            npc.setCustomName(Text.literal("DEBUG NPC — ПКМ"));
            npc.setCustomNameVisible(true);
            boolean ok = world.spawnEntity(npc);
            lastSpawnError = ok ? "" : "debug spawnEntity=false";
            return "spawnEntity=" + ok + " uuid=" + npc.getUuid() + " removed=" + npc.isRemoved()
                    + " pos=" + (int) x + "," + (int) player.getY() + "," + (int) z;
        } catch (Throwable ex) {
            lastSpawnError = "debug: " + ex;
            return "EXCEPTION " + ex;
        }
    }

    // ================= v77: GUI целиком в Java (датапак удалён) =================

    private static final Map<UUID, Integer> PAGES = new HashMap<>();
    private static final Map<UUID, Integer> ARCHSEL = new HashMap<>();

    private static int runAs(MinecraftServer server, ServerPlayerEntity p, String cmd) {
        try {
            server.getCommandManager().executeWithPrefix(p.getCommandSource().withLevel(4).withSilent(), cmd);
            return 1;
        } catch (Throwable ex) {
            Eiv2Spawn.LOGGER.error("EIV2Spawn: runAs failed: " + cmd, ex);
            return 0;
        }
    }

    private static ItemStack makeItem(ServerWorld world, String iid, int count) {
        String snbt = ItemData.SNBT.get(iid);
        if (snbt == null) return ItemStack.EMPTY;
        try {
            NbtCompound c = StringNbtReader.parse(toCompound(snbt));
            ItemStack s = ItemStack.fromNbtOrEmpty(world.getRegistryManager(), c);
            if (s != null && !s.isEmpty()) {
                s.setCount(Math.max(1, count));
                return s;
            }
        } catch (Throwable ignored) {
        }
        // v78: фолбэк — ванильный предмет по id из SNBT (нормальная иконка вместо бумаги)
        String base = snbt.contains("[") ? snbt.substring(0, snbt.indexOf('[')) : snbt;
        var item = Registries.ITEM.get(Identifier.tryParse(base));
        if (item == null || item == Items.AIR) return ItemStack.EMPTY;
        return new ItemStack(item, Math.max(1, count));
    }

    /** v78: give-SNBT "minecraft:iron_sword[...]" -> NBT-compound {id,count,components} для парсера. */
    private static String toCompound(String g) {
        if (g.startsWith("{")) return g;
        int br = g.indexOf('[');
        if (br < 0) return "{id:\"" + g + "\",count:1}";
        String comps = g.substring(br + 1);
        if (comps.endsWith("]")) comps = comps.substring(0, comps.length() - 1);
        return "{id:\"" + g.substring(0, br) + "\",count:1,components:{" + comps + "}}";
    }

    private static String itemName(String iid) {
        String n = ItemData.NAMES.get(iid);
        return n != null ? n : iid;
    }

    private static ItemStack pane(String color) {
        var item = Registries.ITEM.get(Identifier.of("minecraft", color + "_stained_glass_pane"));
        if (item == null || item == Items.AIR) item = Items.GRAY_STAINED_GLASS_PANE;
        ItemStack s = new ItemStack(item);
        s.set(DataComponentTypes.CUSTOM_NAME, Text.literal(" "));
        return s;
    }

    private static ItemStack namedItem(ServerWorld world, String iid, int count, Text name, List<Text> lore) {
        ItemStack s = makeItem(world, iid, count);
        if (s.isEmpty()) {
            if (iid == null || iid.isEmpty()) return ItemStack.EMPTY;
            var item = Registries.ITEM.get(Identifier.tryParse(iid));
            s = new ItemStack(item != null && item != Items.AIR ? item : Items.PAPER, Math.max(1, count));
        }
        if (name != null) s.set(DataComponentTypes.CUSTOM_NAME, name);
        if (lore != null && !lore.isEmpty()) s.set(DataComponentTypes.LORE, new LoreComponent(lore, List.of()));
        return s;
    }

    private static void fillAll(SimpleInventory inv, String color) {
        for (int i = 0; i < 27; i++) inv.setStack(i, pane(color));
    }

    private static void setSlot(SimpleInventory inv, int slot, ItemStack s) {
        if (slot >= 0 && slot < 27) inv.setStack(slot, s);
    }

    private static int sc(MinecraftServer srv, ServerPlayerEntity p, String o) {
        return PlayerStats.getScore(srv, p, o);
    }

    private static void setSc(MinecraftServer srv, ServerPlayerEntity p, String o, int v) {
        PlayerStats.setScore(srv, p, o, v);
    }

    private static void addSc(MinecraftServer srv, ServerPlayerEntity p, String o, int d) {
        setSc(srv, p, o, sc(srv, p, o) + d);
    }

    private static void tell(ServerPlayerEntity p, String text, Formatting... fmt) {
        p.sendMessage(Text.literal(text).formatted(fmt), false);
    }

    private static void snd(ServerPlayerEntity p, String soundId) {
        runAs(p.getServer(), p, "playsound " + soundId + " master @s");
    }

    private static void giveItem(ServerWorld world, ServerPlayerEntity p, String iid, int count) {
        String g = ItemData.SNBT.get(iid);
        if (g != null) {
            // v78: выдаём командой give (та же SNBT, что была в датапаке — надёжно)
            runAs(world.getServer(), p, "give @s " + g + " " + Math.max(1, count));
            return;
        }
        ItemStack s = makeItem(world, iid, count);
        if (s.isEmpty()) return;
        if (!p.getInventory().insertStack(s)) p.dropItem(s, false, false);
    }

    /** v78: публичная выдача предмета игроку (стартовый сброс в Eiv2Spawn). */
    public static void giveToPlayer(ServerWorld world, ServerPlayerEntity p, String iid, int count) {
        giveItem(world, p, iid, count);
    }

    private static void takeItem(ServerPlayerEntity p, String iid, int n) {
        int need = n;
        var inv = p.getInventory();
        for (int i = 0; i < 36 && need > 0; i++) {
            ItemStack s = inv.getStack(i);
            if (s.isEmpty() || !iid.equals(Sharpen.customData(s).getString("e2_item"))) continue;
            int take = Math.min(need, s.getCount());
            if (take > 0) { s.decrement(take); need -= take; }
        }
        if (need > 0 && !p.getOffHandStack().isEmpty()
                && iid.equals(Sharpen.customData(p.getOffHandStack()).getString("e2_item"))) {
            p.getOffHandStack().decrement(Math.min(need, p.getOffHandStack().getCount()));
        }
    }

    /** Кастомный обработчик: предметы из верха GUI брать нельзя (иначе кнопки утащат в инвентарь). */
    private static class GuiHandler extends GenericContainerScreenHandler {
        GuiHandler(int syncId, net.minecraft.entity.player.PlayerInventory pi, SimpleInventory inv) {
            super(net.minecraft.screen.ScreenHandlerType.GENERIC_9X3, syncId, pi, inv, 3);
        }

        @Override
        public void onSlotClick(int slotIndex, int button, SlotActionType actionType,
                                net.minecraft.entity.player.PlayerEntity player) {
            if (slotIndex >= 0 && slotIndex < 27) {
                if (player instanceof ServerPlayerEntity sp && sp.getWorld() instanceof ServerWorld w) {
                    handleSlotClick(w, sp, slotIndex);
                }
                return;
            }
            super.onSlotClick(slotIndex, button, actionType, player);
        }

        @Override
        public ItemStack quickMove(net.minecraft.entity.player.PlayerEntity player, int slot) {
            return ItemStack.EMPTY;
        }

        @Override
        public boolean canUse(net.minecraft.entity.player.PlayerEntity player) {
            return true;
        }
    }

    /** Совместимость со старым вызовом из Eiv2NpcEntity. */
    public static void openGui(ServerWorld world, ServerPlayerEntity player, Eiv2NpcEntity npc) {
        openGuiForEntity(world, player, npc);
    }

    /** v84: открытие GUI по любой сущности-NPC (роль — по тегам). */
    public static void openGuiForEntity(ServerWorld world, ServerPlayerEntity player, Entity entity) {
        try {
            String role = roleOf(entity);
            if (role == null) return;
            Def d = defByKey(role);
            SimpleInventory inv = new SimpleInventory(27);
            SESSIONS.put(player.getUuid(), inv);
            SESSION_ROLES.put(player.getUuid(), d != null ? d.roleId : 0);
            PAGES.putIfAbsent(player.getUuid(), 0);
            ARCHSEL.putIfAbsent(player.getUuid(), 0);
            drawGui(world, player, inv, role);
            Text title = Text.literal(d != null ? d.name : role)
                    .formatted(d != null ? d.color : Formatting.WHITE, Formatting.BOLD);
            player.openHandledScreen(new SimpleNamedScreenHandlerFactory(
                    (syncId, pi, p) -> new GuiHandler(syncId, pi, inv), title));
        } catch (Throwable ex) {
            Eiv2Spawn.LOGGER.error("EIV2Spawn: NPC openGui error", ex);
        }
    }

    private static void drawGui(ServerWorld world, ServerPlayerEntity p, SimpleInventory inv, String role) {
        switch (role) {
            case "elder" -> drawElder(world, p, inv);
            case "merchant" -> drawMerchant(world, p, inv);
            case "trainer" -> drawTrainer(world, p, inv);
            case "smith" -> drawSmith(world, p, inv);
            case "crafter" -> drawCrafter(world, p, inv);
            case "archivist" -> drawArchivist(world, p, inv);
            case "lorekeeper" -> drawLorekeeper(world, p, inv);
            default -> fillAll(inv, "black");
        }
    }

    private static void handleSlotClick(ServerWorld world, ServerPlayerEntity p, int slot) {
        try {
            SimpleInventory inv = SESSIONS.get(p.getUuid());
            Integer roleId = SESSION_ROLES.get(p.getUuid());
            if (inv == null || roleId == null) return;
            Def d = null;
            for (Def dd : DEFS) if (dd.roleId == roleId) d = dd;
            if (d == null) return;
            Eiv2Spawn.LOGGER.info("EIV2Spawn: gui click role={} slot={} player={}", d.key, slot, p.getName().getString());
            drawGui(world, p, inv, d.key); // кнопки остаются на месте: предмет не берётся
            switch (d.key) {
                case "elder" -> elderClick(world, p, inv, slot);
                case "merchant" -> merchantClick(world, p, inv, slot);
                case "trainer" -> trainerClick(world, p, inv, slot);
                case "crafter" -> crafterClick(world, p, inv, slot);
                case "archivist" -> archivistClick(world, p, inv, slot);
                case "lorekeeper" -> lorekeeperClick(world, p, inv, slot);
                default -> { }
            }
        } catch (Throwable ex) {
            Eiv2Spawn.LOGGER.error("EIV2Spawn: gui click error", ex);
        }
    }

    // ---------- Старейшина (квесты) ----------

    private static void drawElder(ServerWorld world, ServerPlayerEntity p, SimpleInventory inv) {
        fillAll(inv, "black");
        MinecraftServer srv = world.getServer();
        int stage = sc(srv, p, "e2_qstage");
        int prog = sc(srv, p, "e2_qprog"), need = sc(srv, p, "e2_qneed");
        String title, lore1;
        Formatting col;
        switch (stage) {
            case 0 -> {
                if (sc(srv, p, "e2_intro") < 3) { title = "Сначала — к Младе"; lore1 = "Сказительница в доме у площади расскажет о мире. Потом возвращайся."; }
                else { title = "Взять квест: Первые мобы"; lore1 = "Убей 10 любых тварей за городом (белые имена)."; }
                col = Formatting.GOLD;
            }
            case 2 -> { title = "Взять квест: Руки из озера"; lore1 = "Собери 8 Цветков залива (красные маки у города и по берегу)."; col = Formatting.GOLD; }
            case 21 -> {
                int f = countServerItem(p, "bay_flower");
                title = f >= 8 ? "Сдать: 8 Цветков залива" : "Цветков залива: " + f + "/8";
                lore1 = "Красные маки у города и по берегу.";
                col = f >= 8 ? Formatting.GREEN : Formatting.GRAY;
            }
            case 7 -> {
                int s = countServerItem(p, "shard");
                title = s >= 3 ? "Открыть врата (3 осколка)" : "Врата: осколков " + s + "/3";
                lore1 = "Осколки падают с боссов. Арена Архаэля — (902, 304).";
                col = s >= 3 ? Formatting.GREEN : Formatting.GRAY;
            }
            case 8 -> { title = "Взять квест: Новая граница"; lore1 = "Убей 15 обычных тварей границы (белые имена)."; col = Formatting.GOLD; }
            case 12 -> { title = "Все задания выполнены!"; lore1 = "Сердце Бездны ждёт на дальнем юго-востоке."; col = Formatting.AQUA; }
            default -> {
                boolean ready = need > 0 && prog >= need;
                title = ready ? "Сдать квест" : "Квест активен";
                lore1 = "Цель: " + Math.min(prog, Math.max(need, 0)) + "/" + need;
                col = ready ? Formatting.GREEN : Formatting.GRAY;
            }
        }
        setSlot(inv, 4, namedItem(world, "minecraft:book", 1, Text.literal(title).formatted(col, Formatting.BOLD),
                List.of(Text.literal(lore1).formatted(Formatting.GRAY))));
        setSlot(inv, 22, namedItem(world, "minecraft:name_tag", 1, Text.literal("Старейшина Ульрик").formatted(Formatting.GOLD, Formatting.BOLD),
                List.of(Text.literal("Квесты — у меня. Сдача — тоже.").formatted(Formatting.GRAY))));
    }

    private static void elderReward(ServerWorld world, ServerPlayerEntity p, int newStage, int newNeed,
                                     int xp, int money, String item, int itemCnt, String msg) {
        MinecraftServer srv = world.getServer();
        setSc(srv, p, "e2_qstage", newStage);
        setSc(srv, p, "e2_qneed", newNeed);
        setSc(srv, p, "e2_qprog", 0);
        addSc(srv, p, "e2_xp", xp);
        addSc(srv, p, "e2_money", money);
        if (item != null && itemCnt > 0) giveItem(world, p, item, itemCnt);
        tell(p, msg, Formatting.GREEN);
    }

    private static void elderClick(ServerWorld world, ServerPlayerEntity p, SimpleInventory inv, int slot) {
        if (slot != 4) return;
        MinecraftServer srv = world.getServer();
        int stage = sc(srv, p, "e2_qstage");
        int prog = sc(srv, p, "e2_qprog"), need = sc(srv, p, "e2_qneed");
        switch (stage) {
            case 0 -> {
                if (sc(srv, p, "e2_intro") < 3) {
                    tell(p, "Сначала послушай Сказительницу Младу в доме у площади (1005, 168) — она введёт тебя в курс дела.", Formatting.GOLD);
                    break;
                }
                setSc(srv, p, "e2_qstage", 1); setSc(srv, p, "e2_qneed", 10); setSc(srv, p, "e2_qprog", 0);
                addSc(srv, p, "e2_xp", 3);
                snd(p, "minecraft:ui.toast.challenge_complete");
                tell(p, "✔ Квест «Первые мобы»: убей 10 любых тварей за городом (белые имена). Сдай — Ульрику.", Formatting.GREEN);
            }
            case 2 -> {
                setSc(srv, p, "e2_qstage", 21); setSc(srv, p, "e2_qneed", 8); setSc(srv, p, "e2_qprog", 0);
                snd(p, "minecraft:ui.toast.challenge_complete");
                tell(p, "✔ Квест «Руки из озера»: собери 8 Цветков залива (красные маки у города и по берегу). Сдай — Ульрику.", Formatting.GREEN);
            }
            case 21 -> {
                if (countServerItem(p, "bay_flower") >= 8) {
                    takeItem(p, "bay_flower", 8);
                    elderReward(world, p, 3, 1, 51, 60, "star_s", 1,
                            "✔ «Руки из озера» сдано! Дальше: слабая элитка 3 уровня (Надзиратель или Страж маяка).");
                } else {
                    tell(p, "Не хватает Цветков залива (нужно 8).", Formatting.RED);
                }
            }
            case 7 -> {
                if (countServerItem(p, "shard") >= 3) {
                    takeItem(p, "shard", 3);
                    setSc(srv, p, "e2_qstage", 8);
                    tell(p, "🌀 Врата открыты! Архаэль ждёт на юго-западной арене (902, 304).", Formatting.LIGHT_PURPLE, Formatting.BOLD);
                } else {
                    tell(p, "Нужно 3 Осколка врат (падают с боссов).", Formatting.RED);
                }
            }
            case 8 -> {
                setSc(srv, p, "e2_qstage", 9); setSc(srv, p, "e2_qneed", 15); setSc(srv, p, "e2_qprog", 0);
                addSc(srv, p, "e2_xp", 10);
                snd(p, "minecraft:ui.toast.challenge_complete");
                tell(p, "✔ Квест «Новая граница»: убей 15 обычных тварей границы (белые имена; старые тоже считаются). Сдай — Старейшине Ульрику.", Formatting.GREEN);
            }
            case 1, 3, 4, 5, 6, 9, 10, 11 -> {
                if (need <= 0 || prog < need) {
                    tell(p, "Цель ещё не выполнена (" + prog + "/" + need + ").", Formatting.RED);
                    break;
                }
                switch (stage) {
                    case 1 -> elderReward(world, p, 2, 0, 41, 50, "star_s", 1,
                            "✔ Первые мобы готовы! Дальше: 8 Цветков залива у Ульрика.");
                    case 3 -> elderReward(world, p, 4, 1, 85, 100, "star_s", 1,
                            "✔ Слабые элитки готовы! Теперь босс 3 уровня: Хранитель Маяка на северной арене.");
                    case 4 -> elderReward(world, p, 5, 3, 136, 150, "star_b", 1,
                            "✔ Босс ур.3 повержен! Дальше: три босса ур.4 — с его вещами.");
                    case 5 -> elderReward(world, p, 6, 1, 170, 300, "star_b", 1,
                            "✔ Три босса ур.4 пали! Перед финалом — крутая элитка Левиафан (ур.4).");
                    case 6 -> elderReward(world, p, 7, 0, 306, 600, "star_b", 2,
                            "✔ Левиафан готов! Нужны 3 осколка — и врата на юго-западной арене.");
                    case 9 -> elderReward(world, p, 10, 2, 400, 800, "star_b", 1,
                            "✔ Граница удержана! Теперь красные элитки границы: Вождь Стада, Мёрзлый жрец, Матерь Топи, Теневой палач или Страж Бездны — любых двух.");
                    case 10 -> elderReward(world, p, 11, 3, 700, 1500, "star_b", 2,
                            "✔ Элитки границы пали! Дальше — боссы новой границы: Владыка Штормов, Морозный колосс, Матерь Панцирей, Повелитель Ночи.");
                    case 11 -> {
                        elderReward(world, p, 12, 0, 1200, 3000, "essence_fallen", 1,
                                "✔ Боссы границы повержены! Осталось Сердце Бездны на дальнем юго-востоке — последний враг Лощин.");
                        giveItem(world, p, "star_b", 2);
                    }
                    default -> { }
                }
            }
            default -> { }
        }
        drawGui(world, p, inv, "elder");
    }

    // ---------- Сказительница Млада (вводный сюжет, v84) ----------

    private static final String[][] LORE_PAGES = {
            {
                    "Я — Млада, сказительница этого порта.",
                    "Много лет назад Залив был тихим, а город",
                    "— богатым: рыба, мельницы и дорога на",
                    "восток кормили весь берег Лощин.",
                    "Но однажды с глубины поднялась тварь —",
                    "и остальные пошли следом."
            },
            {
                    "Теперь за городом бродят стаи: топляки,",
                    "вепри, тростниковые твари — а вдали",
                    "стерегут боссы старой воды: Хранитель",
                    "Маяка, Хозяйка Глубин и прочие владыки.",
                    "Над всеми ними, в Бездне, — Сердце,"
            },
            {
                    "Что делать тебе, путник, расскажу прямо:",
                    "класс выбирай у Наставника Олафа,",
                    "меч точи у кузнеца Дурина, звёзды и",
                    "зелья бери у Ярины. Пачки тварей ждут",
                    "за городом. А первое дело — у Старейшины",
                    "Ульрика на площади. Иди с миром!"
            }
    };

    private static void drawLorekeeper(ServerWorld world, ServerPlayerEntity p, SimpleInventory inv) {
        fillAll(inv, "black");
        MinecraftServer srv = world.getServer();
        int intro = sc(srv, p, "e2_intro");
        int page = PAGES.getOrDefault(p.getUuid(), 0);
        if (intro >= 3) {
            setSlot(inv, 4, namedItem(world, "minecraft:book", 1,
                    Text.literal("Ты уже слышал сказку, путник").formatted(Formatting.GREEN, Formatting.BOLD),
                    List.of(Text.literal("Ульрик ждёт на площади — первое задание за тобой.").formatted(Formatting.GRAY))));
        } else {
            page = Math.max(0, Math.min(2, page));
            List<Text> lore = new ArrayList<>();
            for (String ln : LORE_PAGES[page]) lore.add(Text.literal(ln).formatted(Formatting.GRAY));
            setSlot(inv, 4, namedItem(world, "minecraft:book", 1,
                    Text.literal("Сказка Млады · " + (page + 1) + "/3").formatted(Formatting.AQUA, Formatting.BOLD), lore));
            if (page < 2) {
                setSlot(inv, 26, namedItem(world, "minecraft:arrow", 1,
                        Text.literal("Далее ▶").formatted(Formatting.GOLD, Formatting.BOLD),
                        List.of(Text.literal("Слушать дальше").formatted(Formatting.GRAY))));
            } else {
                setSlot(inv, 26, namedItem(world, "minecraft:emerald", 1,
                        Text.literal("Понятно! К Ульрику").formatted(Formatting.GREEN, Formatting.BOLD),
                        List.of(Text.literal("Сказка окончена (+15 XP, +10 монет)").formatted(Formatting.GRAY))));
            }
            if (page > 0) {
                setSlot(inv, 20, namedItem(world, "minecraft:arrow", 1,
                        Text.literal("◀ Назад").formatted(Formatting.GRAY, Formatting.BOLD), List.of()));
            }
        }
        setSlot(inv, 22, namedItem(world, "minecraft:name_tag", 1,
                Text.literal("Сказительница Млада").formatted(Formatting.DARK_AQUA, Formatting.BOLD),
                List.of(Text.literal("Дом у площади. Сказки — моя работа.").formatted(Formatting.GRAY))));
    }

    private static void lorekeeperClick(ServerWorld world, ServerPlayerEntity p, SimpleInventory inv, int slot) {
        MinecraftServer srv = world.getServer();
        int intro = sc(srv, p, "e2_intro");
        int page = PAGES.getOrDefault(p.getUuid(), 0);
        if (slot == 26) {
            if (intro >= 3) { p.closeHandledScreen(); return; }
            if (page < 2) {
                PAGES.put(p.getUuid(), page + 1);
                snd(p, "minecraft:ui.button.click");
            } else {
                setSc(srv, p, "e2_intro", 3);
                addSc(srv, p, "e2_xp", 15);
                addSc(srv, p, "e2_money", 10);
                PAGES.put(p.getUuid(), 0);
                snd(p, "minecraft:ui.toast.challenge_complete");
                tell(p, "✔ Сказка окончена! Теперь к Старейшине Ульрику на площадь — за первым заданием.", Formatting.GREEN);
                p.closeHandledScreen();
                return;
            }
        } else if (slot == 20 && page > 0) {
            PAGES.put(p.getUuid(), page - 1);
            snd(p, "minecraft:ui.button.click");
        } else {
            return;
        }
        drawGui(world, p, inv, "lorekeeper");
    }

    // ---------- Торговка (лавка) ----------

    private static final String[] BUY_ITEMS = {"potion_hp", "star_s", "star_b"};
    private static final int[] BUY_PRICES = {12, 60, 250};
    private static final String[] SELL_ITEMS = {"lake_ore", "bay_flower", "lake_iron", "flower_essence", "pearl", "candle"};
    private static final int[] SELL_PRICES = {4, 3, 10, 9, 40, 35};

    private static void drawMerchant(ServerWorld world, ServerPlayerEntity p, SimpleInventory inv) {
        fillAll(inv, "black");
        setSlot(inv, 4, namedItem(world, "minecraft:emerald", 1, Text.literal("Торговка Ярина").formatted(Formatting.AQUA, Formatting.BOLD),
                List.of(Text.literal("Покупка — верхний ряд, продажа — нижний").formatted(Formatting.GRAY))));
        for (int i = 0; i < BUY_ITEMS.length; i++) {
            setSlot(inv, i, namedItem(world, BUY_ITEMS[i], 1, null,
                    List.of(Text.literal("Купить — " + BUY_PRICES[i] + " монет").formatted(Formatting.GOLD))));
        }
        for (int i = 0; i < SELL_ITEMS.length; i++) {
            setSlot(inv, 18 + i, namedItem(world, SELL_ITEMS[i], 1,
                    Text.literal("Продать всё: " + itemName(SELL_ITEMS[i])).formatted(Formatting.YELLOW),
                    List.of(Text.literal(SELL_PRICES[i] + " монет за штуку").formatted(Formatting.GOLD))));
        }
    }

    private static void merchantClick(ServerWorld world, ServerPlayerEntity p, SimpleInventory inv, int slot) {
        MinecraftServer srv = world.getServer();
        if (slot >= 0 && slot < BUY_ITEMS.length) {
            int price = BUY_PRICES[slot];
            int money = sc(srv, p, "e2_money");
            if (money < price) {
                tell(p, "Не хватает монет.", Formatting.RED);
            } else {
                setSc(srv, p, "e2_money", money - price);
                giveItem(world, p, BUY_ITEMS[slot], 1);
                snd(p, "minecraft:entity.item.pickup");
            }
        } else if (slot >= 18 && slot < 18 + SELL_ITEMS.length) {
            int i = slot - 18;
            int cnt = countServerItem(p, SELL_ITEMS[i]);
            if (cnt <= 0) {
                tell(p, "Нет предмета для продажи.", Formatting.RED);
            } else {
                takeItem(p, SELL_ITEMS[i], cnt);
                addSc(srv, p, "e2_money", cnt * SELL_PRICES[i]);
                snd(p, "minecraft:entity.experience_orb.pickup");
            }
        }
        drawGui(world, p, inv, "merchant");
    }

    // ---------- Наставник (класс) ----------

    private static void drawTrainer(ServerWorld world, ServerPlayerEntity p, SimpleInventory inv) {
        fillAll(inv, "black");
        MinecraftServer srv = world.getServer();
        int cls = sc(srv, p, "e2_cls");
        setSlot(inv, 4, namedItem(world, "minecraft:enchanted_book", 1, Text.literal("Наставник Олаф").formatted(Formatting.GREEN, Formatting.BOLD),
                List.of(Text.literal("Выбери путь один раз и навсегда").formatted(Formatting.GRAY))));
        if (cls >= 1 && cls <= 3) {
            String[] names = {"", "Мечник", "Маг", "Танк"};
            setSlot(inv, 13, namedItem(world, "minecraft:enchanted_book", 1,
                    Text.literal("Класс уже выбран: " + names[cls]).formatted(Formatting.GRAY), null));
            return;
        }
        setSlot(inv, 11, namedItem(world, "sword_t1", 1, Text.literal("Мечник").formatted(Formatting.RED, Formatting.BOLD),
                List.of(Text.literal("⚔ Физ. урон: 4.5").formatted(Formatting.RED),
                        Text.literal("💥 Крит: 12% • 🩸 Вампиризм: 4%").formatted(Formatting.GRAY))));
        setSlot(inv, 13, namedItem(world, "wand_t1", 1, Text.literal("Маг").formatted(Formatting.LIGHT_PURPLE, Formatting.BOLD),
                List.of(Text.literal("⚔ Физ. урон: 4.2").formatted(Formatting.RED),
                        Text.literal("💥 Крит: 10% • 🩸 Вампиризм: 4%").formatted(Formatting.GRAY))));
        setSlot(inv, 15, namedItem(world, "axe_t1", 1, Text.literal("Танк").formatted(Formatting.GOLD, Formatting.BOLD),
                List.of(Text.literal("⚔ Физ. урон: 6").formatted(Formatting.RED),
                        Text.literal("💥 Крит: 8% • 🩸 Вампиризм: 6%").formatted(Formatting.GRAY),
                        Text.literal("Стартовый сет + щит").formatted(Formatting.GRAY))));
    }

    private static void trainerClick(ServerWorld world, ServerPlayerEntity p, SimpleInventory inv, int slot) {
        MinecraftServer srv = world.getServer();
        int clsSlot = slot == 11 ? 1 : slot == 13 ? 2 : slot == 15 ? 3 : 0;
        if (clsSlot == 0) return;
        if (sc(srv, p, "e2_cls") >= 1) {
            tell(p, "Ты уже выбрал класс.", Formatting.RED);
            return;
        }
        setSc(srv, p, "e2_cls", clsSlot);
        giveItem(world, p, clsSlot == 1 ? "sword_t1" : clsSlot == 2 ? "wand_t1" : "axe_t1", 1);
        if (clsSlot == 3) giveItem(world, p, "shield_t1", 1);
        giveItem(world, p, "helm_t1", 1);
        giveItem(world, p, "chest_t1", 1);
        giveItem(world, p, "legs_t1", 1);
        giveItem(world, p, "boots_t1", 1);
        addSc(srv, p, "e2_xp", 30);
        addSc(srv, p, "e2_money", 20);
        snd(p, "minecraft:entity.player.levelup");
        tell(p, "✔ Класс выбран! Квесты — у Старейшины Ульрика на площади.", Formatting.GREEN);
        drawGui(world, p, inv, "trainer");
    }

    // ---------- Кузнец (заточка живёт в моде — ПКМ звездой) ----------

    private static void drawSmith(ServerWorld world, ServerPlayerEntity p, SimpleInventory inv) {
        fillAll(inv, "black");
        setSlot(inv, 4, namedItem(world, "minecraft:anvil", 1,
                Text.literal("Заточка Грома").formatted(Formatting.RED, Formatting.BOLD),
                List.of(Text.literal("Звезда + ЛКМ по предмету в инвентаре").formatted(Formatting.GRAY),
                        Text.literal("Шанс падает с уровнем зачарования").formatted(Formatting.GRAY),
                        Text.literal("При провале предмет ЛОМАЕТСЯ.").formatted(Formatting.DARK_RED),
                        Text.literal("Благословенная звезда: без поломки, −1 уровень.").formatted(Formatting.AQUA))));
        setSlot(inv, 22, namedItem(world, "minecraft:iron_ingot", 1, Text.literal("Кузнец Дурин").formatted(Formatting.RED, Formatting.BOLD),
                List.of(Text.literal("Звёзды — у торговки Ярины и с тварей.").formatted(Formatting.GRAY))));
    }

    // ---------- Алхимик (крафты) ----------

    private static final int[] CRAFT_SLOTS = {9, 10, 11, 12, 13, 14, 15, 16, 17, 20, 21, 22, 23, 24, 25, 26};
    private static final int CRAFT_PER_PAGE = 16;

    private static void drawCrafter(ServerWorld world, ServerPlayerEntity p, SimpleInventory inv) {
        fillAll(inv, "black");
        MinecraftServer srv = world.getServer();
        int page = PAGES.getOrDefault(p.getUuid(), 0);
        int totalPages = Math.max(1, (RecipeData.RECIPES.length + CRAFT_PER_PAGE - 1) / CRAFT_PER_PAGE);
        page = Math.max(0, Math.min(page, totalPages - 1));
        PAGES.put(p.getUuid(), page);
        setSlot(inv, 4, namedItem(world, "crafting_table", 1,
                Text.literal("Крафты алхимика").formatted(Formatting.LIGHT_PURPLE, Formatting.BOLD),
                List.of(Text.literal("Страница " + (page + 1) + "/" + totalPages).formatted(Formatting.GRAY))));
        if (page > 0) {
            setSlot(inv, 0, namedItem(world, "minecraft:arrow", 1, Text.literal("◀ Назад").formatted(Formatting.WHITE), null));
        }
        if (page < totalPages - 1) {
            setSlot(inv, 8, namedItem(world, "minecraft:arrow", 1, Text.literal("Вперёд ▶").formatted(Formatting.WHITE), null));
        }
        int recipes = sc(srv, p, "e2_recipes");
        for (int i = 0; i < CRAFT_SLOTS.length; i++) {
            int idx = page * CRAFT_PER_PAGE + i;
            if (idx >= RecipeData.RECIPES.length) break;
            RecipeData.Recipe r = RecipeData.RECIPES[idx];
            boolean unlocked = r.bit() < 0 || ((recipes >>> r.bit()) & 1) == 1;
            if (!unlocked) {
                setSlot(inv, CRAFT_SLOTS[i], namedItem(world, "minecraft:book", 1,
                        Text.literal(itemName(r.out())).formatted(Formatting.GRAY),
                        List.of(Text.literal("Рецепт ещё не изучен").formatted(Formatting.RED))));
            } else {
                List<Text> lore = new ArrayList<>();
                for (int m = 0; m < r.mats().length; m++) {
                    lore.add(Text.literal("• " + itemName(r.mats()[m]) + " ×" + r.counts()[m]).formatted(Formatting.GRAY));
                }
                lore.add(Text.literal("Нажми — создать").formatted(Formatting.GREEN));
                setSlot(inv, CRAFT_SLOTS[i], namedItem(world, r.out(), r.cnt(), null, lore));
            }
        }
    }

    private static void crafterClick(ServerWorld world, ServerPlayerEntity p, SimpleInventory inv, int slot) {
        MinecraftServer srv = world.getServer();
        int page = PAGES.getOrDefault(p.getUuid(), 0);
        int totalPages = Math.max(1, (RecipeData.RECIPES.length + CRAFT_PER_PAGE - 1) / CRAFT_PER_PAGE);
        if (slot == 0 && page > 0) {
            PAGES.put(p.getUuid(), Math.max(0, page - 1));
        } else if (slot == 8 && page < totalPages - 1) {
            PAGES.put(p.getUuid(), Math.min(totalPages - 1, page + 1));
        } else {
            int pos = -1;
            for (int i = 0; i < CRAFT_SLOTS.length; i++) if (CRAFT_SLOTS[i] == slot) pos = i;
            if (pos >= 0) {
                int idx = page * CRAFT_PER_PAGE + pos;
                if (idx < RecipeData.RECIPES.length) {
                    RecipeData.Recipe r = RecipeData.RECIPES[idx];
                    int recipes = sc(srv, p, "e2_recipes");
                    if (r.bit() >= 0 && ((recipes >>> r.bit()) & 1) == 0) {
                        tell(p, "Рецепт не изучен.", Formatting.RED);
                    } else {
                        boolean enough = true;
                        for (int m = 0; m < r.mats().length && enough; m++) {
                            if (countServerItem(p, r.mats()[m]) < r.counts()[m]) {
                                tell(p, "Не хватает: " + itemName(r.mats()[m]) + " ×" + r.counts()[m], Formatting.RED);
                                enough = false;
                            }
                        }
                        if (enough) {
                            for (int m = 0; m < r.mats().length; m++) takeItem(p, r.mats()[m], r.counts()[m]);
                            giveItem(world, p, r.out(), r.cnt());
                            snd(p, "minecraft:entity.item.pickup");
                            tell(p, "✔ Создано: " + itemName(r.out()), Formatting.GREEN);
                        }
                    }
                }
            }
        }
        drawGui(world, p, inv, "crafter");
    }

    // ---------- Архивариус (база мобов и боссов) ----------

    private static void drawArchivist(ServerWorld world, ServerPlayerEntity p, SimpleInventory inv) {
        fillAll(inv, "black");
        int sel = ARCHSEL.getOrDefault(p.getUuid(), 0);
        if (sel <= 0) {
            int page = Math.max(0, Math.min(PAGES.getOrDefault(p.getUuid(), 0), 1));
            PAGES.put(p.getUuid(), page);
            setSlot(inv, 4, namedItem(world, "minecraft:bookshelf", 1,
                    Text.literal("Архив Лощин").formatted(Formatting.YELLOW, Formatting.BOLD),
                    List.of(Text.literal("Все твари и боссы: " + ArchivistData.ENTRIES.length).formatted(Formatting.GRAY))));
            if (page > 0) setSlot(inv, 0, namedItem(world, "minecraft:arrow", 1, Text.literal("◀ Назад").formatted(Formatting.WHITE), null));
            if ((page + 1) * 18 < ArchivistData.ENTRIES.length) {
                setSlot(inv, 8, namedItem(world, "minecraft:arrow", 1, Text.literal("Вперёд ▶").formatted(Formatting.WHITE), null));
            }
            for (int i = 0; i < 18; i++) {
                int idx = page * 18 + i;
                if (idx >= ArchivistData.ENTRIES.length) break;
                ArchivistData.Entry e = ArchivistData.ENTRIES[idx];
                Formatting col = e.kind().contains("Босс") ? Formatting.DARK_RED
                        : e.kind().contains("Элит") ? Formatting.RED : Formatting.WHITE;
                String mid = e.icon().contains(":") ? e.icon() : "minecraft:" + e.icon();
                ItemStack st = namedItem(world, mid, 1,
                        Text.literal(e.name()).formatted(col, Formatting.BOLD),
                        List.of(Text.literal("Уровень " + e.lvl() + " • " + e.kind()).formatted(Formatting.GRAY)));
                setSlot(inv, 9 + i, st);
            }
        } else {
            ArchivistData.Entry e = ArchivistData.ENTRIES[Math.min(sel - 1, ArchivistData.ENTRIES.length - 1)];
            setSlot(inv, 0, namedItem(world, "minecraft:arrow", 1, Text.literal("◀ К списку").formatted(Formatting.WHITE), null));
            String mid = e.icon().contains(":") ? e.icon() : "minecraft:" + e.icon();
            Formatting col = e.kind().contains("Босс") ? Formatting.DARK_RED
                    : e.kind().contains("Элит") ? Formatting.RED : Formatting.WHITE;
            List<Text> lore = new ArrayList<>();
            lore.add(Text.literal(e.kind() + " • Уровень " + e.lvl()).formatted(Formatting.GRAY));
            lore.add(Text.literal("❤ Здоровье: " + e.hp()).formatted(Formatting.GREEN));
            if (e.pd() > 0) lore.add(Text.literal("⚔ Физ. урон: " + e.pd()).formatted(Formatting.RED));
            if (e.md() > 0) lore.add(Text.literal("✦ Маг. урон: " + e.md()).formatted(Formatting.LIGHT_PURPLE));
            lore.add(Text.literal("🛡 Броня: " + e.arm()).formatted(Formatting.WHITE));
            if (e.marm() > 0) lore.add(Text.literal("🔮 Маг. броня: " + e.marm()).formatted(Formatting.BLUE));
            lore.add(Text.literal("✦ Опыт: " + e.xp() + " • 🪙 Монеты: " + e.money()).formatted(Formatting.GOLD));
            lore.add(Text.literal("Скорость: " + e.spd()).formatted(Formatting.GRAY));
            setSlot(inv, 4, namedItem(world, mid, 1, Text.literal(e.name()).formatted(col, Formatting.BOLD), lore));
            for (int i = 0; i < e.drops().length && i < 18; i++) {
                ArchivistData.Drop dr = e.drops()[i];
                String dmid = dr.mat().contains(":") ? dr.mat() : "minecraft:" + dr.mat();
                setSlot(inv, 9 + i, namedItem(world, dmid, 1,
                        Text.literal(dr.name()).formatted(Formatting.WHITE),
                        List.of(Text.literal("Шанс: " + dr.chancePct() + "%").formatted(Formatting.GRAY))));
            }
        }
    }

    private static void archivistClick(ServerWorld world, ServerPlayerEntity p, SimpleInventory inv, int slot) {
        int sel = ARCHSEL.getOrDefault(p.getUuid(), 0);
        int page = PAGES.getOrDefault(p.getUuid(), 0);
        if (sel > 0) {
            if (slot == 0) ARCHSEL.put(p.getUuid(), 0);
        } else {
            if (slot == 0 && page > 0) {
                PAGES.put(p.getUuid(), page - 1);
            } else if (slot == 8 && (page + 1) * 18 < ArchivistData.ENTRIES.length) {
                PAGES.put(p.getUuid(), page + 1);
            } else if (slot >= 9 && slot <= 26) {
                int idx = page * 18 + (slot - 9);
                if (idx < ArchivistData.ENTRIES.length) ARCHSEL.put(p.getUuid(), idx + 1);
            }
        }
        drawGui(world, p, inv, "archivist");
    }

    // ---------- сессии ----------

    private static void pollGui(ServerWorld world) {
        if (SESSIONS.isEmpty()) return;
        var pm = world.getServer().getPlayerManager();
        Iterator<Map.Entry<UUID, SimpleInventory>> it = SESSIONS.entrySet().iterator();
        while (it.hasNext()) {
            var en = it.next();
            ServerPlayerEntity p = pm.getPlayer(en.getKey());
            if (p == null || p.currentScreenHandler == p.playerScreenHandler) {
                it.remove();
                SESSION_ROLES.remove(en.getKey());
                PAGES.remove(en.getKey());
                ARCHSEL.remove(en.getKey());
            }
        }
    }
}
