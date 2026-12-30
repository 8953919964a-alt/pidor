package phobias;

import com.google.gson.JsonArray;
import com.google.gson.JsonElement;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import net.minecraft.block.Block;
import net.minecraft.block.BlockState;
import net.minecraft.block.Blocks;
import net.minecraft.block.ButtonBlock;
import net.minecraft.entity.Entity;
import net.minecraft.entity.EntityType;
import net.minecraft.entity.ItemEntity;
import net.minecraft.entity.LightningEntity;
import net.minecraft.entity.LivingEntity;
import net.minecraft.entity.attribute.EntityAttribute;
import net.minecraft.entity.attribute.EntityAttributeInstance;
import net.minecraft.entity.damage.DamageSource;
import net.minecraft.entity.effect.StatusEffectInstance;
import net.minecraft.entity.mob.MobEntity;
import net.minecraft.entity.mob.PathAwareEntity;
import net.minecraft.entity.mob.SpiderEntity;
import net.minecraft.entity.passive.BatEntity;
import net.minecraft.entity.passive.ChickenEntity;
import net.minecraft.entity.passive.CowEntity;
import net.minecraft.entity.passive.FishEntity;
import net.minecraft.entity.passive.FrogEntity;
import net.minecraft.entity.player.PlayerInventory;
import net.minecraft.entity.vehicle.TntMinecartEntity;
import net.minecraft.item.Item;
import net.minecraft.item.ItemStack;
import net.minecraft.item.Items;
import net.minecraft.registry.Registries;
import net.minecraft.registry.entry.RegistryEntry;
import net.minecraft.screen.FurnaceScreenHandler;
import net.minecraft.screen.ScreenHandler;
import net.minecraft.server.MinecraftServer;
import net.minecraft.server.network.ServerPlayerEntity;
import net.minecraft.server.world.ServerWorld;
import net.minecraft.text.Text;
import net.minecraft.util.Identifier;
import net.minecraft.util.hit.BlockHitResult;
import net.minecraft.util.math.BlockPos;
import net.minecraft.util.math.Box;
import net.minecraft.util.math.Vec3d;
import net.minecraft.util.hit.HitResult;
import net.minecraft.network.packet.s2c.play.CloseScreenS2CPacket;
import net.minecraft.world.World;

import java.io.File;
import java.io.FileReader;
import java.io.FileWriter;
import java.nio.file.Files;
import java.util.ArrayList;
import java.util.Collections;
import java.util.EnumSet;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Random;
import java.util.Set;

/**
 * Server-side state and per-tick effects for all 30 phobias.
 * State is persisted to phobias.json in the server working directory.
 */
public class PhobiaManager {
    /** Marker prefix for HUD sync messages intercepted on the client. */
    public static final String MARKER = "PHOBIAS_DATA|";

    private static final File SAVE_FILE = new File("phobias.json");
    private static final Random RANDOM = new Random();

    private static final Map<String, Set<Phobia>> DATA = new HashMap<String, Set<Phobia>>();
    private static final Map<String, Phobia> NEXT = new HashMap<String, Phobia>();
    private static final Map<String, Long> LAST_GRANT_TICK = new HashMap<String, Long>();
    private static final Map<String, Long> LAST_SEEN_TICK = new HashMap<String, Long>();

    // spawned minions per player uuid-string
    private static final Map<String, Entity> FROGS = new HashMap<String, Entity>();
    private static final Map<String, Entity> DUCKS = new HashMap<String, Entity>();
    private static final Map<String, Entity> BATS = new HashMap<String, Entity>();

    // misc per-player tick state
    private static final Map<String, Float> LAST_HEALTH = new HashMap<String, Float>();
    private static final Map<String, Integer> SPIN_TICKS = new HashMap<String, Integer>();
    private static final Map<String, ScreenHandler> OPEN_HANDLER = new HashMap<String, ScreenHandler>();
    private static final Map<String, Long> OPEN_SINCE = new HashMap<String, Long>();
    private static final Map<String, Map<String, Integer>> NOSO_BOOSTED = new HashMap<String, Map<String, Integer>>();
    private static final Map<String, Long> COOLDOWNS = new HashMap<String, Long>();

    private static boolean loaded = false;
    private static long tickCounter = 0L;
    private static int timerMinutes = 5;
    private static boolean timerEnabled = true;

    private static RegistryEntry<EntityAttribute> cachedMaxHealth;
    private static RegistryEntry<EntityAttribute> cachedScale;
    private static final Map<String, RegistryEntry<?>> EFFECT_CACHE = new HashMap<String, RegistryEntry<?>>();
    private static World.ExplosionSourceType cachedExplosionType;

    private static final Set<String> UNDEAD_IDS = new HashSet<String>();
    private static final Set<String> BAD_EFFECT_IDS = new HashSet<String>();

    static {
        UNDEAD_IDS.add("zombie");
        UNDEAD_IDS.add("skeleton");
        UNDEAD_IDS.add("drowned");
        UNDEAD_IDS.add("husk");
        UNDEAD_IDS.add("stray");
        UNDEAD_IDS.add("wither_skeleton");
        UNDEAD_IDS.add("phantom");
        UNDEAD_IDS.add("wither");
        UNDEAD_IDS.add("zombie_villager");
        UNDEAD_IDS.add("zombie_horse");
        UNDEAD_IDS.add("skeleton_horse");
        UNDEAD_IDS.add("zoglin");
        UNDEAD_IDS.add("bogged");

        BAD_EFFECT_IDS.add("poison");
        BAD_EFFECT_IDS.add("fatal_poison");
        BAD_EFFECT_IDS.add("wither");
        BAD_EFFECT_IDS.add("blindness");
        BAD_EFFECT_IDS.add("weakness");
        BAD_EFFECT_IDS.add("mining_fatigue");
        BAD_EFFECT_IDS.add("slowness");
        BAD_EFFECT_IDS.add("nausea");
        BAD_EFFECT_IDS.add("hunger");
        BAD_EFFECT_IDS.add("darkness");
        BAD_EFFECT_IDS.add("levitation");
        BAD_EFFECT_IDS.add("unluck");
        BAD_EFFECT_IDS.add("infested");
    }

    public static void log(String msg) {
        System.out.println("[Phobias] " + msg);
    }

    private static String key(ServerPlayerEntity p) {
        return p.getUuidAsString();
    }

    // ---------------------------------------------------------------- state

    public static synchronized Set<Phobia> getPhobias(ServerPlayerEntity p) {
        Set<Phobia> s = DATA.get(key(p));
        if (s == null) {
            return EnumSet.noneOf(Phobia.class);
        }
        return EnumSet.copyOf(s);
    }

    public static synchronized boolean has(ServerPlayerEntity p, Phobia phobia) {
        Set<Phobia> s = DATA.get(key(p));
        return s != null && s.contains(phobia);
    }

    public static synchronized boolean addPhobia(ServerPlayerEntity p, Phobia phobia) {
        String k = key(p);
        Set<Phobia> s = DATA.get(k);
        if (s == null) {
            s = EnumSet.noneOf(Phobia.class);
            DATA.put(k, s);
        }
        if (s.contains(phobia)) {
            return false;
        }
        s.add(phobia);
        if (NEXT.get(k) == phobia) {
            NEXT.remove(k);
        }
        updatePlayerAttributes(p);
        sendSync(p);
        save();
        return true;
    }

    public static synchronized boolean removePhobia(ServerPlayerEntity p, Phobia phobia) {
        String k = key(p);
        Set<Phobia> s = DATA.get(k);
        if (s == null || !s.contains(phobia)) {
            return false;
        }
        s.remove(phobia);
        cleanupMinionFor(p, phobia);
        updatePlayerAttributes(p);
        sendSync(p);
        save();
        return true;
    }

    public static synchronized Phobia giveRandom(ServerPlayerEntity p) {
        Phobia pick = pickUnseen(p);
        if (pick == null) {
            return null;
        }
        addPhobia(p, pick);
        return pick;
    }

    public static synchronized Phobia removeRandom(ServerPlayerEntity p) {
        Set<Phobia> owned = getPhobias(p);
        if (owned.isEmpty()) {
            return null;
        }
        List<Phobia> list = new ArrayList<Phobia>(owned);
        Phobia pick = list.get(RANDOM.nextInt(list.size()));
        removePhobia(p, pick);
        return pick;
    }

    public static synchronized void removeAllPhobias(ServerPlayerEntity p) {
        String k = key(p);
        Set<Phobia> s = DATA.get(k);
        if (s != null) {
            List<Phobia> copy = new ArrayList<Phobia>(s);
            for (Phobia ph : copy) {
                cleanupMinionFor(p, ph);
            }
            s.clear();
        }
        NEXT.remove(k);
        updatePlayerAttributes(p);
        sendSync(p);
        save();
    }

    public static synchronized void resetAll() {
        for (Entity e : new ArrayList<Entity>(FROGS.values())) killEntity(e);
        for (Entity e : new ArrayList<Entity>(DUCKS.values())) killEntity(e);
        for (Entity e : new ArrayList<Entity>(BATS.values())) killEntity(e);
        FROGS.clear();
        DUCKS.clear();
        BATS.clear();
        DATA.clear();
        NEXT.clear();
        LAST_GRANT_TICK.clear();
        save();
        // resync everyone online on next tick (LAST_SEEN cleared below triggers join sync)
        LAST_SEEN_TICK.clear();
    }

    /** Next phobia the timer will grant (pre-picked per player). */
    public static synchronized Phobia getNext(ServerPlayerEntity p) {
        String k = key(p);
        Phobia n = NEXT.get(k);
        if (n != null) {
            Set<Phobia> owned = DATA.get(k);
            if (owned == null || !owned.contains(n)) {
                return n;
            }
            NEXT.remove(k);
        }
        Phobia pick = pickUnseen(p);
        if (pick != null) {
            NEXT.put(k, pick);
        }
        return pick;
    }

    private static Phobia pickUnseen(ServerPlayerEntity p) {
        Set<Phobia> owned = DATA.get(key(p));
        List<Phobia> candidates = new ArrayList<Phobia>();
        for (Phobia ph : Phobia.values()) {
            if (owned == null || !owned.contains(ph)) {
                candidates.add(ph);
            }
        }
        if (candidates.isEmpty()) {
            return null;
        }
        return candidates.get(RANDOM.nextInt(candidates.size()));
    }

    public static int getTimerMinutes() {
        return timerMinutes;
    }

    public static boolean isTimerEnabled() {
        return timerEnabled;
    }

    public static synchronized void setTimerEnabled(boolean enabled) {
        timerEnabled = enabled;
        save();
    }

    public static synchronized void setTimerMinutes(int minutes) {
        timerMinutes = minutes;
        timerEnabled = minutes > 0;
        save();
    }

    // ---------------------------------------------------------------- sync

    public static void sendSync(ServerPlayerEntity p) {
        if (p == null) {
            return;
        }
        Set<Phobia> owned = getPhobias(p);
        StringBuilder sb = new StringBuilder();
        sb.append(MARKER);
        boolean first = true;
        for (Phobia ph : Phobia.values()) {
            if (owned.contains(ph)) {
                if (!first) sb.append(",");
                sb.append(ph.getId());
                first = false;
            }
        }
        try {
            p.sendMessage(Text.literal(sb.toString()), false);
        } catch (Exception ignored) {
        }
    }

    // ---------------------------------------------------------------- persistence

    public static synchronized void load() {
        if (loaded) {
            return;
        }
        loaded = true;
        try {
            if (!SAVE_FILE.exists()) {
                return;
            }
            String text = new String(Files.readAllBytes(SAVE_FILE.toPath()), "UTF-8");
            if (text.trim().isEmpty()) {
                return;
            }
            JsonObject root = JsonParser.parseString(text).getAsJsonObject();
            if (root.has("timerMinutes")) {
                timerMinutes = root.get("timerMinutes").getAsInt();
            }
            if (root.has("timerEnabled")) {
                timerEnabled = root.get("timerEnabled").getAsBoolean();
            }
            if (root.has("players")) {
                JsonObject players = root.getAsJsonObject("players");
                for (Map.Entry<String, JsonElement> e : players.entrySet()) {
                    Set<Phobia> set = EnumSet.noneOf(Phobia.class);
                    JsonArray arr = e.getValue().getAsJsonArray();
                    for (JsonElement el : arr) {
                        Phobia ph = Phobia.fromId(el.getAsString());
                        if (ph != null) set.add(ph);
                    }
                    DATA.put(e.getKey(), set);
                }
            }
            if (root.has("next")) {
                JsonObject nextObj = root.getAsJsonObject("next");
                for (Map.Entry<String, JsonElement> e : nextObj.entrySet()) {
                    Phobia ph = Phobia.fromId(e.getValue().getAsString());
                    if (ph != null) NEXT.put(e.getKey(), ph);
                }
            }
            log("Loaded phobia data for " + DATA.size() + " player(s). Timer: "
                    + (timerEnabled ? timerMinutes + " min" : "off") + ".");
        } catch (Exception ex) {
            log("Failed to load phobias.json: " + ex);
        }
    }

    public static synchronized void save() {
        try {
            JsonObject root = new JsonObject();
            root.addProperty("timerMinutes", timerMinutes);
            root.addProperty("timerEnabled", timerEnabled);
            JsonObject players = new JsonObject();
            for (Map.Entry<String, Set<Phobia>> e : DATA.entrySet()) {
                JsonArray arr = new JsonArray();
                for (Phobia ph : e.getValue()) {
                    arr.add(ph.getId());
                }
                players.add(e.getKey(), arr);
            }
            root.add("players", players);
            JsonObject nextObj = new JsonObject();
            for (Map.Entry<String, Phobia> e : NEXT.entrySet()) {
                nextObj.addProperty(e.getKey(), e.getValue().getId());
            }
            root.add("next", nextObj);
            FileWriter w = new FileWriter(SAVE_FILE);
            try {
                w.write(root.toString());
            } finally {
                w.close();
            }
        } catch (Exception ex) {
            log("Failed to save phobias.json: " + ex);
        }
    }

    // ---------------------------------------------------------------- helpers

    @SuppressWarnings("unchecked")
    private static <T extends Entity> EntityType<T> entityType(String id) {
        Object v = Registries.ENTITY_TYPE.get(Identifier.ofVanilla(id));
        return (EntityType<T>) v;
    }

    @SuppressWarnings("unchecked")
    private static RegistryEntry<EntityAttribute> attributeEntry(String... ids) {
        for (String id : ids) {
            java.util.Optional opt = Registries.ATTRIBUTE.getEntry(Identifier.ofVanilla(id));
            if (opt.isPresent()) {
                return (RegistryEntry<EntityAttribute>) opt.get();
            }
        }
        return null;
    }

    private static RegistryEntry<EntityAttribute> maxHealthEntry() {
        if (cachedMaxHealth == null) {
            cachedMaxHealth = attributeEntry("max_health", "generic.max_health");
        }
        return cachedMaxHealth;
    }

    private static RegistryEntry<EntityAttribute> scaleEntry() {
        if (cachedScale == null) {
            cachedScale = attributeEntry("scale", "generic.scale");
        }
        return cachedScale;
    }

    @SuppressWarnings("unchecked")
    private static void applyEffect(ServerPlayerEntity p, String effectId, int amplifier, int duration) {
        RegistryEntry<?> entry = EFFECT_CACHE.get(effectId);
        if (entry == null) {
            java.util.Optional opt = Registries.STATUS_EFFECT.getEntry(Identifier.ofVanilla(effectId));
            if (!opt.isPresent()) {
                return;
            }
            entry = (RegistryEntry) opt.get();
            EFFECT_CACHE.put(effectId, entry);
        }
        p.addStatusEffect(new StatusEffectInstance((RegistryEntry) entry, duration, amplifier, true, false, false));
    }

    private static World.ExplosionSourceType explosionType() {
        if (cachedExplosionType == null) {
            try {
                cachedExplosionType = World.ExplosionSourceType.valueOf("MOB");
            } catch (Exception e) {
                try {
                    cachedExplosionType = World.ExplosionSourceType.valueOf("BLOCK");
                } catch (Exception e2) {
                    cachedExplosionType = World.ExplosionSourceType.values()[0];
                }
            }
        }
        return cachedExplosionType;
    }

    private static Block blockById(String id) {
        Object v = Registries.BLOCK.get(Identifier.ofVanilla(id));
        return (Block) v;
    }

    private static Block airBlock() {
        return blockById("air");
    }

    private static void closeScreen(ServerPlayerEntity p) {
        try {
            ScreenHandler handler = p.currentScreenHandler;
            int syncId = handler != null ? handler.syncId : 0;
            p.currentScreenHandler = p.playerScreenHandler;
            if (p.networkHandler != null) {
                p.networkHandler.sendPacket(new CloseScreenS2CPacket(syncId));
            }
        } catch (Exception e) {
            log("closeScreen failed: " + e);
        }
    }

    private static void explode(ServerWorld world, Entity source, double x, double y, double z,
                                float power, boolean destroy) {
        try {
            world.createExplosion(source, x, y, z, power, destroy, explosionType());
        } catch (Exception e) {
            log("Explosion failed: " + e);
        }
    }

    private static void killEntity(Entity e) {
        if (e != null && !e.isRemoved()) {
            try {
                e.remove(Entity.RemovalReason.DISCARDED);
            } catch (Exception ignored) {
            }
        }
    }

    private static boolean cooldownReady(String keyStr, long ticks) {
        Long until = COOLDOWNS.get(keyStr);
        if (until == null || tickCounter >= until.longValue()) {
            COOLDOWNS.put(keyStr, tickCounter + ticks);
            return true;
        }
        return false;
    }

    private static boolean cooldownCheck(String keyStr) {
        Long until = COOLDOWNS.get(keyStr);
        return until != null && tickCounter < until.longValue();
    }

    public static boolean isUndead(Entity attacker) {
        if (attacker == null) {
            return false;
        }
        try {
            Identifier id = Registries.ENTITY_TYPE.getId(attacker.getType());
            return id != null && UNDEAD_IDS.contains(id.getPath());
        } catch (Exception e) {
            return false;
        }
    }

    private static final Set<Entity> DAMAGE_GUARD =
            Collections.newSetFromMap(new java.util.WeakHashMap<Entity, Boolean>());

    /** Called from EntityDamageMixin: Necrophobia doubles undead damage. */
    public static boolean shouldDoubleDamage(Entity victim, DamageSource source) {
        if (DAMAGE_GUARD.contains(victim)) {
            return false;
        }
        if (victim instanceof ServerPlayerEntity) {
            ServerPlayerEntity p = (ServerPlayerEntity) victim;
            return has(p, Phobia.NECROPHOBIA) && isUndead(source.getAttacker());
        }
        return false;
    }

    public static boolean applyDoubledDamage(Entity victim, ServerWorld world, DamageSource source, float amount) {
        DAMAGE_GUARD.add(victim);
        try {
            return victim.damage(world, source, amount * 2.0F);
        } finally {
            DAMAGE_GUARD.remove(victim);
        }
    }

    private static int surfaceY(ServerWorld world, int x, int z) {
        for (int y = 319; y >= -64; y--) {
            BlockState state = world.getBlockState(new BlockPos(x, y, z));
            if (!state.isAir()) {
                return y + 1;
            }
        }
        return 64;
    }

    private static boolean exposedToSky(ServerWorld world, BlockPos pos) {
        int x = pos.getX();
        int z = pos.getZ();
        for (int y = pos.getY() + 2; y < pos.getY() + 80; y++) {
            if (!world.getBlockState(new BlockPos(x, y, z)).isAir()) {
                return false;
            }
        }
        return true;
    }

    private static void updatePlayerAttributes(ServerPlayerEntity p) {
        if (p == null) {
            return;
        }
        try {
            // Vestiphobia: each armor piece lowers max health.
            RegistryEntry<EntityAttribute> mh = maxHealthEntry();
            if (mh != null) {
                EntityAttributeInstance inst = p.getAttributeInstance(mh);
                double base = 20.0;
                if (has(p, Phobia.VESTIPHOBIA)) {
                    PlayerInventory inv = p.getInventory();
                    int pieces = 0;
                    for (int i = 0; i < 4; i++) {
                        ItemStack s = inv.getArmorStack(i);
                        if (s != null && !s.isEmpty()) pieces++;
                    }
                    base = Math.max(2.0, 20.0 - 2.0 * pieces);
                }
                if (inst != null) {
                    inst.setBaseValue(base);
                }
                float maxH = p.getMaxHealth();
                if (p.getHealth() > maxH) {
                    p.setHealth(maxH);
                }
            }
            // Phobophobia: grow with the number of phobias.
            RegistryEntry<EntityAttribute> sc = scaleEntry();
            if (sc != null) {
                EntityAttributeInstance inst = p.getAttributeInstance(sc);
                double scale = 1.0;
                if (has(p, Phobia.PHOBOPHOBIA)) {
                    scale = 1.0 + 0.12 * getPhobias(p).size();
                }
                if (inst != null) {
                    inst.setBaseValue(scale);
                }
            }
        } catch (Exception e) {
            log("updatePlayerAttributes failed: " + e);
        }
    }

    // ---------------------------------------------------------------- minions

    private static void cleanupMinionFor(ServerPlayerEntity p, Phobia phobia) {
        String k = key(p);
        if (phobia == Phobia.BATRACHOPHOBIA) {
            killEntity(FROGS.remove(k));
        } else if (phobia == Phobia.ANATIDAEPHOBIA) {
            killEntity(DUCKS.remove(k));
        } else if (phobia == Phobia.CHIROPTOPHOBIA) {
            killEntity(BATS.remove(k));
        }
    }

    private static Entity spawnMob(ServerWorld world, String id, double x, double y, double z) {
        Entity e = null;
        if (id.equals("frog")) {
            e = new FrogEntity(entityType("frog"), world);
        } else if (id.equals("chicken")) {
            e = new ChickenEntity(entityType("chicken"), world);
        } else if (id.equals("bat")) {
            e = new BatEntity(entityType("bat"), world);
        }
        if (e == null) {
            return null;
        }
        e.setPosition(x, y, z);
        world.spawnEntity(e);
        return e;
    }

    private static boolean isDeadOrGone(Entity e) {
        if (e == null || e.isRemoved()) {
            return true;
        }
        if (e instanceof LivingEntity) {
            return ((LivingEntity) e).getHealth() <= 0.0F;
        }
        return false;
    }

    private static void maintainFrog(ServerPlayerEntity p, ServerWorld world) {
        String k = key(p);
        Entity frog = FROGS.get(k);
        if (isDeadOrGone(frog)) {
            frog = spawnMob(world, "frog",
                    p.getX() + 2.0, p.getY() + 1.0, p.getZ() + 2.0);
            if (frog == null) return;
            frog.setInvulnerable(true);
            try {
                frog.setCustomName(Text.literal("§aImmortal Frog"));
            } catch (Exception ignored) {
            }
            FROGS.put(k, frog);
        }
        if (frog instanceof LivingEntity) {
            LivingEntity lf = (LivingEntity) frog;
            lf.setInvulnerable(true);
            float max = lf.getMaxHealth();
            if (lf.getHealth() < max) {
                lf.setHealth(max);
            }
        }
        if (frog instanceof FrogEntity) {
            ((FrogEntity) frog).setFrogTarget(p);
        }
        if (frog instanceof MobEntity) {
            ((MobEntity) frog).setTarget(p);
        }
        double distSq = frog.squaredDistanceTo(p.getX(), p.getY(), p.getZ());
        if (distSq > 24.0 * 24.0 || (tickCounter % 200 == 0 && distSq > 12.0 * 12.0)) {
            frog.setPosition(p.getX() + 2.0, p.getY() + 1.0, p.getZ() + 2.0);
            frog.setVelocity(Vec3d.ZERO);
        }
    }

    private static void maintainDuck(ServerPlayerEntity p, ServerWorld world) {
        String k = key(p);
        Entity duck = DUCKS.get(k);
        if (isDeadOrGone(duck)) {
            duck = spawnMob(world, "chicken",
                    p.getX(), p.getY() + 1.0, p.getZ());
            if (duck == null) return;
            try {
                duck.setCustomName(Text.literal("Duck"));
                duck.setCustomNameVisible(true);
            } catch (Exception ignored) {
            }
            DUCKS.put(k, duck);
        }
        // "A duck watches you": keep it in front of the player, facing them.
        double yawRad = Math.toRadians(p.getYaw());
        double fx = -Math.sin(yawRad);
        double fz = Math.cos(yawRad);
        double tx = p.getX() + fx * 4.0;
        double tz = p.getZ() + fz * 4.0;
        double distSq = duck.squaredDistanceTo(tx, p.getY(), tz);
        if (distSq > 2.0 * 2.0 || tickCounter % 100 == 0) {
            duck.setPosition(tx, p.getY() + 0.5, tz);
            duck.setVelocity(Vec3d.ZERO);
        }
        double dx = p.getX() - duck.getX();
        double dz = p.getZ() - duck.getZ();
        float yaw = (float) Math.toDegrees(Math.atan2(-dx, dz));
        duck.setYaw(yaw);
        duck.setPitch(0.0F);
    }

    private static void maintainBat(ServerPlayerEntity p, ServerWorld world) {
        String k = key(p);
        Entity bat = BATS.get(k);
        if (isDeadOrGone(bat)) {
            bat = spawnMob(world, "bat",
                    p.getX() + (RANDOM.nextDouble() - 0.5) * 4.0,
                    p.getY() + 4.0,
                    p.getZ() + (RANDOM.nextDouble() - 0.5) * 4.0);
            if (bat == null) return;
            BATS.put(k, bat);
        }
        if (bat instanceof MobEntity) {
            ((MobEntity) bat).setTarget(p);
        }
        double distSq = bat.squaredDistanceTo(p.getX(), p.getY(), p.getZ());
        if (distSq > 32.0 * 32.0) {
            bat.setPosition(p.getX(), p.getY() + 4.0, p.getZ());
            bat.setVelocity(Vec3d.ZERO);
        }
    }

    // ---------------------------------------------------------------- tick

    public static void onServerTick(MinecraftServer server) {
        if (server == null) {
            return;
        }
        if (!loaded) {
            load();
        }
        tickCounter++;
        List<ServerPlayerEntity> players;
        try {
            players = server.getPlayerManager().getPlayerList();
        } catch (Exception e) {
            return;
        }
        if (players == null) {
            return;
        }
        for (ServerPlayerEntity p : players) {
            try {
                tickPlayer(p, server);
            } catch (Exception e) {
                log("tickPlayer failed for " + p.getName().getString() + ": " + e);
            }
        }
    }

    private static void tickPlayer(ServerPlayerEntity p, MinecraftServer server) {
        String k = key(p);
        ServerWorld world = (ServerWorld) p.getWorld();

        if (!LAST_SEEN_TICK.containsKey(k)) {
            LAST_SEEN_TICK.put(k, tickCounter);
            LAST_GRANT_TICK.put(k, tickCounter);
            sendSync(p);
            updatePlayerAttributes(p);
            LAST_HEALTH.put(k, p.getHealth());
        }

        Set<Phobia> owned = getPhobias(p);
        if (owned.isEmpty()) {
            detectDamageForSpin(p, k, false);
            return;
        }

        // ---- timer: gain a new phobia every X minutes
        if (timerEnabled && timerMinutes > 0) {
            Long last = LAST_GRANT_TICK.get(k);
            if (last == null) {
                LAST_GRANT_TICK.put(k, tickCounter);
            } else if (tickCounter - last.longValue() >= (long) timerMinutes * 1200L) {
                LAST_GRANT_TICK.put(k, tickCounter);
                Phobia nxt = getNext(p);
                if (nxt != null && addPhobia(p, nxt)) {
                    try {
                        p.sendMessage(Text.literal("§dYou gained a new phobia: §l" + nxt.getDisplayName()
                                + "§r§7 - " + nxt.getDescription()), false);
                    } catch (Exception ignored) {
                    }
                }
            }
        }

        // ---- Tachophobia: cannot sprint
        if (owned.contains(Phobia.TACHOPHOBIA) && p.isSprinting()) {
            p.setSprinting(false);
        }

        // ---- Acrophobia: fall faster
        if (owned.contains(Phobia.ACROPHOBIA) && !p.isOnGround()) {
            Vec3d v = p.getVelocity();
            if (v.y < 0.0) {
                double ny = Math.max(v.y * 1.08, -14.0);
                p.setVelocity(v.x, ny, v.z);
            }
        }

        // ---- Aquaphobia: water burns like lava
        if (owned.contains(Phobia.AQUAPHOBIA) && p.isTouchingWater()) {
            if (cooldownReady(k + ":aqua", 20)) {
                p.damage(world, p.getDamageSources().lava(), 1.0F);
                p.setOnFireForTicks(60);
            }
        }

        // ---- Pyrophobia: fire lasts its full time
        if (owned.contains(Phobia.PYROPHOBIA) && p.isOnFire()) {
            p.setOnFireForTicks(200);
        }

        // ---- Heliophobia: sunlight sets you on fire
        if (owned.contains(Phobia.HELIOPHOBIA) && world.isDay()) {
            if (cooldownReady(k + ":helio", 10)
                    && exposedToSky(world, BlockPos.ofFloored(p.getPos()))) {
                p.setOnFireForTicks(60);
            }
        }

        // ---- Aurophobia: carrying gold damages you
        if (owned.contains(Phobia.AUROPHOBIA)) {
            PlayerInventory inv = p.getInventory();
            boolean hasGold = false;
            for (int i = 0; i < inv.size(); i++) {
                ItemStack s = inv.getStack(i);
                if (s != null && !s.isEmpty()) {
                    Identifier id = Registries.ITEM.getId(s.getItem());
                    if (id != null && id.getPath().contains("gold")) {
                        hasGold = true;
                        break;
                    }
                }
            }
            if (hasGold && cooldownReady(k + ":gold", 10)) {
                p.damage(world, p.getDamageSources().generic(), 1.0F);
            }
        }

        // ---- Claustrophobia: tight spaces -> Mining Fatigue + Weakness
        if (owned.contains(Phobia.CLAUSTRPOHOBIA) && tickCounter % 20 == 0) {
            Box box = new Box(p.getX() - 0.3, p.getY(), p.getZ() - 0.3,
                    p.getX() + 0.3, p.getY() + 1.8, p.getZ() + 0.3);
            boolean tight = false;
            try {
                tight = world.getBlockCollisions(p, box).iterator().hasNext();
            } catch (Exception ignored) {
            }
            if (tight) {
                applyEffect(p, "mining_fatigue", 0, 60);
                applyEffect(p, "weakness", 0, 60);
            }
        }

        // ---- Achluophobia: total darkness -> barely see (blindness)
        if (owned.contains(Phobia.ACHLUOPHOBIA) && tickCounter % 20 == 0) {
            int light = 15;
            try {
                light = world.getLightLevel(BlockPos.ofFloored(p.getPos()));
            } catch (Exception ignored) {
            }
            if (light <= 3) {
                applyEffect(p, "blindness", 0, 60);
            }
        }

        // ---- Arachnophobia: spiders targeting you move faster
        if (owned.contains(Phobia.ARACHNOPHOBIA)) {
            for (Entity e : world.getOtherEntities(p, new Box(p.getX() - 32, p.getY() - 32, p.getZ() - 32, p.getX() + 32, p.getY() + 32, p.getZ() + 32))) {
                if (e instanceof SpiderEntity) {
                    double d2 = e.squaredDistanceTo(p.getX(), p.getY(), p.getZ());
                    if (d2 < 32.0 * 32.0) {
                        Vec3d sp = e.getVelocity();
                        Vec3d toP = p.getPos().subtract(e.getPos());
                        toP = new Vec3d(toP.x, 0.0, toP.z);
                        if (toP.lengthSquared() > 0.001) {
                            toP = toP.normalize();
                            double speed = Math.max(0.55, Math.sqrt(sp.x * sp.x + sp.z * sp.z) * 1.7);
                            e.setVelocity(toP.x * speed, sp.y, toP.z * speed);
                        }
                    }
                }
            }
        }

        // ---- Aphenphosmphobia: touching any mob launches you away
        if (owned.contains(Phobia.APHENPHOSMPHOBIA) && !cooldownCheck(k + ":touch")) {
            for (Entity e : world.getOtherEntities(p, new Box(p.getX() - 2, p.getY() - 2, p.getZ() - 2, p.getX() + 2, p.getY() + 2, p.getZ() + 2))) {
                if (e instanceof LivingEntity && e != p && !(e instanceof net.minecraft.entity.decoration.ArmorStandEntity)) {
                    double d2 = e.squaredDistanceTo(p.getX(), p.getY(), p.getZ());
                    if (d2 < 1.5 * 1.5) {
                        Vec3d dir = p.getPos().subtract(e.getPos());
                        dir = new Vec3d(dir.x, 0.0, dir.z);
                        if (dir.lengthSquared() > 0.0001) {
                            dir = dir.normalize();
                        }
                        p.setVelocity(dir.x * 1.4, 0.75, dir.z * 1.4);
                                COOLDOWNS.put(k + ":touch", tickCounter + 15);
                        break;
                    }
                }
            }
        }

        // ---- Nosophobia: negative effects one level stronger
        if (owned.contains(Phobia.NOSOPHOBIA) && tickCounter % 10 == 0) {
            Map<String, Integer> boosted = NOSO_BOOSTED.get(k);
            if (boosted == null) {
                boosted = new HashMap<String, Integer>();
                NOSO_BOOSTED.put(k, boosted);
            }
            List<StatusEffectInstance> effects = new ArrayList<StatusEffectInstance>(p.getStatusEffects());
            for (StatusEffectInstance inst : effects) {
                try {
                    String fullId = inst.getEffectType().getIdAsString();
                    int colon = fullId.indexOf(':');
                    String path = colon >= 0 ? fullId.substring(colon + 1) : fullId;
                    if (!BAD_EFFECT_IDS.contains(path)) {
                        continue;
                    }
                    int curAmp = inst.getAmplifier();
                    Integer already = boosted.get(path);
                    if (already != null && already.intValue() == curAmp) {
                        continue; // already boosted by us
                    }
                    if (already != null && already.intValue() < curAmp) {
                        // externally applied stronger effect -> boost again
                    } else if (already != null && already.intValue() > curAmp) {
                        continue; // our boost is still active
                    }
                    int dur = inst.getDuration();
                    if (dur < 0) dur = 200;
                    int newAmp = curAmp + 1;
                    p.addStatusEffect(new StatusEffectInstance(inst.getEffectType(), dur, newAmp, true, false, false));
                    boosted.put(path, Integer.valueOf(newAmp));
                } catch (Exception ignored) {
                }
            }
        }

        // ---- Phobophobia + Vestiphobia attribute upkeep
        if ((owned.contains(Phobia.PHOBOPHOBIA) || owned.contains(Phobia.VESTIPHOBIA)) && tickCounter % 20 == 0) {
            updatePlayerAttributes(p);
        }

        // ---- Mysophobia: random items turn into dirt
        if (owned.contains(Phobia.MYSOPHOBIA) && cooldownReady(k + ":myso", 300)) {
            PlayerInventory inv = p.getInventory();
            List<Integer> slots = new ArrayList<Integer>();
            for (int i = 0; i < 36; i++) {
                ItemStack s = inv.getStack(i);
                if (s != null && !s.isEmpty()) slots.add(Integer.valueOf(i));
            }
            if (!slots.isEmpty()) {
                int slot = slots.get(RANDOM.nextInt(slots.size())).intValue();
                int cnt = inv.getStack(slot).getCount();
                inv.setStack(slot, new ItemStack(Items.DIRT, cnt));
            }
        }

        // ---- Ataxophobia: inventory rearranges itself
        if (owned.contains(Phobia.ATAXOPHOBIA) && cooldownReady(k + ":ataxo", 200)) {
            PlayerInventory inv = p.getInventory();
            List<ItemStack> stacks = new ArrayList<ItemStack>();
            for (int i = 0; i < 36; i++) {
                stacks.add(inv.getStack(i));
            }
            Collections.shuffle(stacks, RANDOM);
            for (int i = 0; i < 36; i++) {
                inv.setStack(i, stacks.get(i));
            }
        }

        // ---- Heptadecaphobia: stacks limited to 17
        if (owned.contains(Phobia.HEPTADECAPHOBIA) && tickCounter % 10 == 0) {
            PlayerInventory inv = p.getInventory();
            for (int i = 0; i < 36; i++) {
                ItemStack s = inv.getStack(i);
                if (s != null && !s.isEmpty() && s.getCount() > 17) {
                    int excess = s.getCount() - 17;
                    Item item = s.getItem();
                    s.setCount(17);
                    ItemEntity dropped = new ItemEntity(world, p.getX(), p.getY() + 1.0, p.getZ(),
                            new ItemStack(item, excess));
                    world.spawnEntity(dropped);
                }
            }
        }

        // ---- Koumpounophobia: seeing a button teleports you randomly
        if (owned.contains(Phobia.KOUMPOUNOPHOBIA) && tickCounter % 10 == 0 && !cooldownCheck(k + ":koumpo")) {
            try {
                HitResult hit = p.raycast(16.0, 1.0F, false);
                if (hit != null && "BLOCK".equals(hit.getType().name())) {
                    BlockHitResult bhr = (BlockHitResult) hit;
                    Block block = world.getBlockState(bhr.getBlockPos()).getBlock();
                    if (block instanceof ButtonBlock) {
                        int tx = (int) Math.floor(p.getX()) + RANDOM.nextInt(81) - 40;
                        int tz = (int) Math.floor(p.getZ()) + RANDOM.nextInt(81) - 40;
                        int ty = surfaceY(world, tx, tz);
                        p.teleport(world, tx + 0.5, ty + 0.01, tz + 0.5, Collections.emptySet(),
                                p.getYaw(), p.getPitch(), false);
                        COOLDOWNS.put(k + ":koumpo", tickCounter + 100);
                    }
                }
            } catch (Exception e) {
                log("Koumpounophobia teleport failed: " + e);
            }
        }

        // ---- Mageirocophobia: using a furnace makes it explode
        if (owned.contains(Phobia.MAGEIROCOPHOBIA)) {
            ScreenHandler handler = p.currentScreenHandler;
            if (handler instanceof FurnaceScreenHandler && OPEN_HANDLER.get(k) != handler) {
                OPEN_HANDLER.put(k, handler);
                BlockPos center = BlockPos.ofFloored(p.getPos());
                boolean exploded = false;
                for (int dx = -4; dx <= 4 && !exploded; dx++) {
                    for (int dy = -2; dy <= 2 && !exploded; dy++) {
                        for (int dz = -4; dz <= 4 && !exploded; dz++) {
                            BlockPos bp = new BlockPos(center.getX() + dx, center.getY() + dy, center.getZ() + dz);
                            BlockState st = world.getBlockState(bp);
                            if (st.isOf(blockById("furnace")) || st.isOf(blockById("blast_furnace")) || st.isOf(blockById("smoker"))) {
                                explode(world, null, bp.getX() + 0.5, bp.getY() + 0.5, bp.getZ() + 0.5, 4.0F, true);
                                exploded = true;
                            }
                        }
                    }
                }
                if (exploded) {
                    try {
                        closeScreen(p);
                    } catch (Exception ignored) {
                    }
                }
            }
        }

        // ---- Decidophobia: menu open too long -> explode
        if (owned.contains(Phobia.DECIDOPHOBIA)) {
            ScreenHandler handler = p.currentScreenHandler;
            boolean menuOpen = handler != null && handler != p.playerScreenHandler;
            if (menuOpen) {
                if (OPEN_HANDLER.get(k) != handler) {
                    OPEN_HANDLER.put(k, handler);
                    OPEN_SINCE.put(k, Long.valueOf(tickCounter));
                } else {
                    Long since = OPEN_SINCE.get(k);
                    if (since != null && tickCounter - since.longValue() > 200) {
                        explode(world, p, p.getX(), p.getY() + 0.5, p.getZ(), 4.0F, false);
                        try {
                            closeScreen(p);
                        } catch (Exception ignored) {
                        }
                        OPEN_HANDLER.remove(k);
                        OPEN_SINCE.remove(k);
                    }
                }
            } else {
                OPEN_HANDLER.remove(k);
                OPEN_SINCE.remove(k);
            }
        }

        // ---- Trypophobia: holes to the void spawn near you
        if (owned.contains(Phobia.TRYPOPHOBIA) && cooldownReady(k + ":trypo", 400)) {
            int cx = (int) Math.floor(p.getX());
            int cz = (int) Math.floor(p.getZ());
            int dx = 0;
            int dz = 0;
            while (Math.abs(dx) < 3 && Math.abs(dz) < 3) {
                dx = RANDOM.nextInt(11) - 5;
                dz = RANDOM.nextInt(11) - 5;
            }
            int hx = cx + dx;
            int hz = cz + dz;
            int top = surfaceY(world, hx, hz);
            for (int ox = -1; ox <= 1; ox++) {
                for (int oz = -1; oz <= 1; oz++) {
                    for (int oy = 0; oy < 4; oy++) {
                        BlockPos bp = new BlockPos(hx + ox, top - 1 - oy, hz + oz);
                        try {
                            world.setBlockState(bp, airBlock().getDefaultState(), 3);
                        } catch (Exception ignored) {
                        }
                    }
                }
            }
        }

        // ---- Bovinophobia: all cows try to kill you
        if (owned.contains(Phobia.BOVINOPHOBIA) && tickCounter % 20 == 0) {
            for (Entity e : world.getOtherEntities(p, new Box(p.getX() - 48, p.getY() - 32, p.getZ() - 48, p.getX() + 48, p.getY() + 32, p.getZ() + 48))) {
                if (e instanceof CowEntity) {
                    double d2 = e.squaredDistanceTo(p.getX(), p.getY(), p.getZ());
                    if (d2 < 48.0 * 48.0) {
                        ((MobEntity) e).setTarget(p);
                        if (e instanceof PathAwareEntity) {
                            ((PathAwareEntity) e).getNavigation().startMovingTo(p, 1.3);
                        }
                        if (d2 < 1.8 * 1.8 && !cooldownCheck(k + ":cow")) {
                            p.damage(world, e.getDamageSources().mobAttack((LivingEntity) e), 2.0F);
                            COOLDOWNS.put(k + ":cow", tickCounter + 12);
                        }
                    }
                }
            }
        }

        // ---- Ichthyophobia: all fish try to kill you
        if (owned.contains(Phobia.ICHTHYOPHOBIA) && tickCounter % 20 == 0) {
            for (Entity e : world.getOtherEntities(p, new Box(p.getX() - 32, p.getY() - 32, p.getZ() - 32, p.getX() + 32, p.getY() + 32, p.getZ() + 32))) {
                if (e instanceof FishEntity) {
                    double d2 = e.squaredDistanceTo(p.getX(), p.getY(), p.getZ());
                    if (d2 < 32.0 * 32.0) {
                        ((MobEntity) e).setTarget(p);
                        if (e instanceof PathAwareEntity) {
                            ((PathAwareEntity) e).getNavigation().startMovingTo(p, 1.2);
                        }
                        if (d2 < 1.5 * 1.5 && !cooldownCheck(k + ":fish")) {
                            p.damage(world, e.getDamageSources().mobAttack((LivingEntity) e), 1.0F);
                            COOLDOWNS.put(k + ":fish", tickCounter + 12);
                        }
                    }
                }
            }
        }

        // ---- Astraphobia: constant storm + lightning
        if (owned.contains(Phobia.ASTAPHOBIA)) {
            if (tickCounter % 20 == 0) {
                world.setRainGradient(1.0F);
                world.setThunderGradient(1.0F);
            }
            if (RANDOM.nextInt(1000) == 0) {
                double lx = p.getX() + (RANDOM.nextDouble() - 0.5) * 24.0;
                double lz = p.getZ() + (RANDOM.nextDouble() - 0.5) * 24.0;
                int ly = surfaceY(world, (int) Math.floor(lx), (int) Math.floor(lz));
                EntityType<LightningEntity> type = entityType("lightning_bolt");
                if (type != null) {
                    LightningEntity bolt = new LightningEntity(type, world);
                    bolt.setPosition(lx, ly, lz);
                    world.spawnEntity(bolt);
                }
            }
        }

        // ---- Siderodromophobia: TNT minecarts fall on you
        if (owned.contains(Phobia.SIDERODROMOPHOBIA) && cooldownReady(k + ":sidero", 500)) {
            EntityType<TntMinecartEntity> type = entityType("tnt_minecart");
            if (type != null) {
                TntMinecartEntity cart = new TntMinecartEntity(type, world);
                cart.setPosition(p.getX() + (RANDOM.nextDouble() - 0.5) * 6.0,
                        p.getY() + 18.0,
                        p.getZ() + (RANDOM.nextDouble() - 0.5) * 6.0);
                cart.setVelocity(0.0, -1.0, 0.0);
                world.spawnEntity(cart);
                try {
                    cart.prime();
                } catch (Exception ignored) {
                }
            }
        }

        // ---- Minions: bat / duck / frog
        if (owned.contains(Phobia.CHIROPTOPHOBIA)) {
            maintainBat(p, world);
        }
        if (owned.contains(Phobia.ANATIDAEPHOBIA)) {
            maintainDuck(p, world);
        }
        if (owned.contains(Phobia.BATRACHOPHOBIA)) {
            maintainFrog(p, world);
        }

        // ---- Algophobia: camera barrel roll on damage
        detectDamageForSpin(p, k, true);
    }

    private static void detectDamageForSpin(ServerPlayerEntity p, String k, boolean active) {
        float health = p.getHealth();
        Float last = LAST_HEALTH.get(k);
        if (last != null && active && health < last.floatValue() - 0.01F) {
            SPIN_TICKS.put(k, Integer.valueOf(16));
        }
        LAST_HEALTH.put(k, Float.valueOf(health));
        Integer spin = SPIN_TICKS.get(k);
        if (spin != null && spin.intValue() > 0 && active) {
            p.setYaw(p.getYaw() + 22.5F);
            if (spin.intValue() <= 1) {
                SPIN_TICKS.remove(k);
            } else {
                SPIN_TICKS.put(k, Integer.valueOf(spin.intValue() - 1));
            }
        }
    }
}
