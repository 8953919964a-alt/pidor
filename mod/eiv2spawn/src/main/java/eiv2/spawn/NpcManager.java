package eiv2.spawn;

import net.minecraft.component.DataComponentTypes;
import net.minecraft.component.type.LoreComponent;
import net.minecraft.component.type.NbtComponent;
import net.minecraft.entity.Entity;
import net.minecraft.entity.EntityType;
import net.minecraft.entity.EquipmentSlot;
import net.minecraft.entity.SpawnReason;
import net.minecraft.inventory.SimpleInventory;
import net.minecraft.item.ItemStack;
import net.minecraft.item.Items;
import net.minecraft.nbt.NbtCompound;
import net.minecraft.nbt.NbtElement;
import net.minecraft.nbt.NbtList;
import net.minecraft.registry.Registries;
import net.minecraft.screen.GenericContainerScreenHandler;
import net.minecraft.screen.SimpleNamedScreenHandlerFactory;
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

    private static String roleOf(Eiv2NpcEntity npc) {
        if (npc.role != null && !npc.role.isEmpty()) return npc.role;
        for (Def d : DEFS) if (npc.getCommandTags().contains("e2_" + d.key)) return d.key;
        return null;
    }

    /** v73: маркеры квестов Cristalix-стиля — «!» есть квест, «?» можно сдать. По ближайшему игроку. */
    private static void updateQuestMarkers(MinecraftServer server, ServerWorld world) {
        for (Entity e : world.iterateEntities()) {
            if (!(e instanceof Eiv2NpcEntity npc)) continue;
            String role = roleOf(npc);
            if (!"elder".equals(role) && !"trainer".equals(role)) continue;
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

    private static String questMarker(MinecraftServer server, Eiv2NpcEntity npc, String role) {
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

    /** Легаси-сущности старых версий в сохранённых мирах: тела-зомби-жители, хитбоксы, тексты, вагонетки. */
    private static boolean isLegacy(Entity e) {
        var tags = e.getCommandTags();
        if (e.getType() == EntityType.CHEST_MINECART) {
            for (String t : tags) if (t.startsWith("e2_gui")) return true;
            return false;
        }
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
        try {
            Entity ent = ModEntities.NPC.create(world, SpawnReason.COMMAND);
            if (!(ent instanceof Eiv2NpcEntity npc)) {
                lastSpawnError = "create null/non-npc " + d.key;
                Eiv2Spawn.LOGGER.warn("EIV2Spawn: NPC create returned null/non-npc for " + d.key);
                fallbackSummon(world, d);
                return;
            }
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
                // профессия и персистентность — тем же NBT, что раньше писал датапак summon'ом
                npc.addCommandTag("e2init");
                Eiv2Spawn.runSilent(world.getServer(),
                        "data merge entity @e[tag=e2init,limit=1] {PersistenceRequired:1b,VillagerData:{type:\"minecraft:plains\",profession:\"minecraft:" + d.prof + "\",level:5}}");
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
            String cmd = "summon eiv2:npc " + d.x + " " + d.y + " " + d.z
                    + " {Tags:[\"e2_npc\",\"e2_" + d.key + "\",\"e2_v14\"],PersistenceRequired:1b,Silent:1b,Invulnerable:1b,NoAI:1b,CustomNameVisible:1b,"
                    + "CustomName:'{\"text\":\"" + d.name + " — ПКМ: " + d.hint + "\",\"color\":\"" + d.color.getName() + "\",\"bold\":true}',"
                    + "VillagerData:{type:\"minecraft:plains\",profession:\"minecraft:" + d.prof + "\",level:5},E2Role:\"" + d.key + "\",Offers:{Recipes:[]},"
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
            Entity ent = ModEntities.NPC.create(world, SpawnReason.COMMAND);
            if (ent == null) { lastSpawnError = "debug create=null"; return "create=null"; }
            if (!(ent instanceof Eiv2NpcEntity npc)) { lastSpawnError = "debug wrong type"; return "wrong type: " + ent.getType(); }
            npc.role = "elder";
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

    private static NbtCompound guiStorage(ServerWorld world) {
        try {
            return world.getServer().getDataCommandStorage().get(GUI_STORAGE);
        } catch (Throwable ex) {
            return null;
        }
    }

    /** Текст из NBT-компонента с сохранением цвета/жирности/курсива (фолбэк parseItem). */
    private static Text textFromNbt(NbtElement el) {
        try {
            if (el instanceof net.minecraft.nbt.NbtString ns) return Text.literal(ns.asString());
            if (!(el instanceof NbtCompound nc)) return null;
            String txt = nc.contains("text") ? nc.getString("text") : "";
            var mutable = Text.literal(txt);
            java.util.List<Formatting> fmts = new ArrayList<>();
            if (nc.contains("color")) {
                Formatting f = Formatting.byName(nc.getString("color"));
                if (f != null) fmts.add(f);
            }
            if (nc.getBoolean("bold")) fmts.add(Formatting.BOLD);
            if (nc.getBoolean("italic")) fmts.add(Formatting.ITALIC); // italic:false — дефолт имени предмета, Formatting.NOT_ITALIC в 1.21.4 нет
            if (nc.getBoolean("underlined")) fmts.add(Formatting.UNDERLINE);
            if (nc.getBoolean("strikethrough")) fmts.add(Formatting.STRIKETHROUGH);
            if (nc.getBoolean("obfuscated")) fmts.add(Formatting.OBFUSCATED);
            if (!fmts.isEmpty()) mutable.formatted(fmts.toArray(new Formatting[0]));
            return mutable;
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static ItemStack parseItem(ServerWorld world, NbtCompound c) {
        if (c == null || !c.contains("id")) return ItemStack.EMPTY;
        try {
            ItemStack s = ItemStack.fromNbtOrEmpty(world.getRegistryManager(), c);
            if (s != null && !s.isEmpty()) return s;
        } catch (Throwable ignored) {
        }
        // фолбэк: собираем вручную (id/count + custom_data/custom_name), если NBT-парсер споткнулся на компонентах
        try {
            Identifier id = Identifier.tryParse(c.getString("id"));
            if (id == null) return ItemStack.EMPTY;
            var item = Registries.ITEM.get(id);
            if (item == null || item == Items.AIR) return ItemStack.EMPTY;
            int count = c.contains("count") ? Math.max(1, c.getInt("count")) : 1;
            ItemStack stack = new ItemStack(item, count);
            NbtCompound comps = c.getCompound("components");
            if (comps.contains("minecraft:custom_data")) {
                stack.set(DataComponentTypes.CUSTOM_DATA, NbtComponent.of(comps.getCompound("minecraft:custom_data")));
            }
            if (comps.contains("minecraft:custom_name")) {
                Text nm = textFromNbt(comps.get("minecraft:custom_name"));
                if (nm != null && !nm.getString().isEmpty()) stack.set(DataComponentTypes.CUSTOM_NAME, nm);
            }
            // v65: лор больше не теряем в фолбэке (раньше оставались только имя+data — ванильный вид)
            if (comps.contains("minecraft:lore")) {
                try {
                    NbtList loreList = comps.getList("minecraft:lore", NbtElement.COMPOUND_TYPE);
                    java.util.List<Text> lines = new ArrayList<>();
                    for (int li = 0; li < loreList.size(); li++) {
                        Text lt = textFromNbt(loreList.get(li));
                        if (lt != null) lines.add(lt);
                    }
                    if (!lines.isEmpty()) stack.set(DataComponentTypes.LORE, new LoreComponent(lines, java.util.List.of()));
                } catch (Throwable ignored) {
                }
            }
            return stack;
        } catch (Throwable ex) {
            return ItemStack.EMPTY;
        }
    }

    private static int fillFromStorage(ServerWorld world, SimpleInventory inv, NbtCompound gui) {
        NbtList items = gui.getList("items", NbtElement.COMPOUND_TYPE);
        int nonEmpty = 0;
        for (int i = 0; i < 27; i++) {
            ItemStack st = i < items.size() ? parseItem(world, items.getCompound(i)) : ItemStack.EMPTY;
            inv.setStack(i, st);
            if (!st.isEmpty()) nonEmpty++;
        }
        return nonEmpty;
    }

    /** Команда от лица игрока с правами 4: без withLevel(4) source игрока (lvl 0 без читов) не проходит node function — молчаливый отказ. */
    private static int runAs(MinecraftServer server, ServerPlayerEntity p, String cmd) {
        try {
            server.getCommandManager().executeWithPrefix(p.getCommandSource().withLevel(4).withSilent(), cmd);
            return 1;
        } catch (Throwable ex) {
            Eiv2Spawn.LOGGER.error("EIV2Spawn: runAs failed: " + cmd, ex);
            return 0;
        }
    }

    /** Открытие GUI по ПКМ: датапак рисует меню в storage, мод открывает экран со своим инвентарём. */
    public static void openGui(ServerWorld world, ServerPlayerEntity player, Eiv2NpcEntity npc) {
        try {
            String role = roleOf(npc);
            if (role == null) return;
            Def d = defByKey(role);
            runAs(world.getServer(), player, "scoreboard players set @s e2_guirole " + (d != null ? d.roleId : 0));
            int execRes = runAs(world.getServer(), player, "function eiv2:npc_" + role);

            SimpleInventory inv = new SimpleInventory(27);
            NbtCompound gui = guiStorage(world);
            int storageItems = gui != null ? gui.getList("items", NbtElement.COMPOUND_TYPE).size() : -1;
            int parsed = gui != null ? fillFromStorage(world, inv, gui) : 0;
            Eiv2Spawn.LOGGER.info("EIV2Spawn: openGui role={} execRes={} storageItems={} parsed={} dirty={}", role, execRes, storageItems, parsed, gui != null && gui.getBoolean("dirty"));
            Eiv2Spawn.runSilent(world.getServer(), "data modify storage e2:gui dirty set value 0b");
            SESSIONS.put(player.getUuid(), inv);
            SESSION_ROLES.put(player.getUuid(), d != null ? d.roleId : 0);

            Text title = Text.literal(d != null ? d.name : role)
                    .formatted(d != null ? d.color : Formatting.WHITE, Formatting.BOLD);
            player.openHandledScreen(new SimpleNamedScreenHandlerFactory(
                    (syncId, pi, p) -> GenericContainerScreenHandler.createGeneric9x3(syncId, pi, inv), title));
        } catch (Throwable ex) {
            Eiv2Spawn.LOGGER.error("EIV2Spawn: NPC openGui error", ex);
        }
    }

    /** Клики по GUI: кнопки с e2_act на курсоре/в инвентаре -> #act + eiv2:gui_click датапака. */
    private static void pollClicks(ServerWorld world, ServerPlayerEntity p) {
        try {
            ItemStack cursor = p.currentScreenHandler.getCursorStack();
            int act = actOf(cursor);
            if (act != 0) {
                p.currentScreenHandler.setCursorStack(ItemStack.EMPTY);
                handleGuiAct(world, p, act);
                return;
            }
            var inv = p.getInventory();
            for (int i = 0; i < inv.size(); i++) {
                int a = actOf(inv.getStack(i));
                if (a != 0) {
                    inv.setStack(i, ItemStack.EMPTY);
                    handleGuiAct(world, p, a);
                    return;
                }
            }
        } catch (Throwable ex) {
            Eiv2Spawn.LOGGER.error("EIV2Spawn: NPC click poll error", ex);
        }
    }

    private static void handleGuiAct(ServerWorld world, ServerPlayerEntity p, int act) {
        Eiv2Spawn.runSilent(world.getServer(), "scoreboard players set #act e2_state " + act);
        runAs(world.getServer(), p, "function eiv2:gui_click");
        if (act == 900) p.closeHandledScreen();
    }

    private static int actOf(ItemStack s) {
        if (s == null || s.isEmpty()) return 0;
        try {
            NbtComponent c = s.getOrDefault(DataComponentTypes.CUSTOM_DATA, NbtComponent.DEFAULT);
            return c == null ? 0 : c.copyNbt().getInt("e2_act");
        } catch (Throwable ignored) {
            return 0;
        }
    }

    private static boolean hasGuiMark(ItemStack s) {
        try {
            NbtComponent c = s.getOrDefault(DataComponentTypes.CUSTOM_DATA, NbtComponent.DEFAULT);
            return c != null && c.copyNbt().contains("e2_gui");
        } catch (Throwable ignored) {
            return false;
        }
    }

    /** Вернуть игроку вещи, случайно положенные в контейнер GUI (не e2_gui кнопки). */
    private static void returnDeposited(ServerPlayerEntity p, SimpleInventory inv) {
        try {
            for (int i = 0; i < inv.size(); i++) {
                ItemStack s = inv.getStack(i);
                if (s.isEmpty() || hasGuiMark(s)) continue;
                if (!p.getInventory().insertStack(s)) p.dropItem(s, false);
            }
        } catch (Throwable ignored) {
        }
    }

    /** Каждый тик: закрытые сессии долой; dirty=1 в storage — обновить открытые экраны. */
    private static void pollGui(ServerWorld world) {
        if (SESSIONS.isEmpty()) return;
        var pm = world.getServer().getPlayerManager();
        Iterator<Map.Entry<UUID, SimpleInventory>> it = SESSIONS.entrySet().iterator();
        while (it.hasNext()) {
            var en = it.next();
            ServerPlayerEntity p = pm.getPlayer(en.getKey());
            if (p == null || p.currentScreenHandler == p.playerScreenHandler) {
                if (p != null) returnDeposited(p, en.getValue());
                it.remove();
                SESSION_ROLES.remove(en.getKey());
                if (p != null) {
                    runAs(world.getServer(), p, "scoreboard players set @s e2_guirole 0");
                    runAs(world.getServer(), p, "clear @s *[custom_data~{e2_gui:1b}]");
                }
            } else {
                pollClicks(world, p);
            }
        }
        if (SESSIONS.isEmpty()) return;
        NbtCompound gui = guiStorage(world);
        if (gui != null && gui.getBoolean("dirty")) {
            int srole = gui.getInt("role");
            for (Map.Entry<UUID, SimpleInventory> en : SESSIONS.entrySet()) {
                int want = SESSION_ROLES.getOrDefault(en.getKey(), 0);
                if (srole == 0 || want == 0 || want == srole) fillFromStorage(world, en.getValue(), gui);
            }
            Eiv2Spawn.runSilent(world.getServer(), "data modify storage e2:gui dirty set value 0b");
        }
    }
}
