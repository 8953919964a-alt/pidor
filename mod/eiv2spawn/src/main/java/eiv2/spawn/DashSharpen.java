package eiv2.spawn;

import net.minecraft.component.DataComponentTypes;
import net.minecraft.component.type.NbtComponent;
import net.minecraft.entity.player.PlayerEntity;
import net.minecraft.item.ItemStack;
import net.minecraft.nbt.NbtCompound;
import net.minecraft.server.network.ServerPlayerEntity;
import net.minecraft.util.Hand;
import net.minecraft.util.ActionResult;
import net.minecraft.util.math.Vec3d;
import net.minecraft.world.World;

import java.util.HashMap;
import java.util.Map;
import java.util.UUID;

/**
 * Способности игрока поверх датапака:
 *  - дэш на F (команда /eiv2dash от клиента): рывок вперёд ~15 блоков, кулдаун 2 секунды;
 *  - заточка кликом: ПКМ звездой заточки по оружию Эйвары в другой руке —
 *    вся математика заточки остаётся в датапаке (eiv2:enhance_start).
 */
public class DashSharpen {
    private static final Map<UUID, Long> LAST_DASH = new HashMap<>();
    private static final Map<UUID, Vec3d> LAST_POS = new HashMap<>();
    private static final Map<UUID, Long> PENDING = new HashMap<>();
    private static final long DASH_CD_TICKS = 40;

    /** Позиции игроков прошлого тика + отложенные дэши: подхватываем клиентский предикт без второго импульса. */
    public static void onServerTick(net.minecraft.server.MinecraftServer server) {
        try {
            long now = server.getTicks();
            for (var p : server.getPlayerManager().getPlayerList()) {
                Vec3d cur = p.getPos();
                Vec3d prev = LAST_POS.get(p.getUuid());
                Long until = PENDING.get(p.getUuid());
                if (until != null && prev != null) {
                    if (adoptIfFast(p, prev, cur)) {
                        PENDING.remove(p.getUuid());
                    } else if (now > until) {
                        applyFull(p);
                        PENDING.remove(p.getUuid());
                    }
                }
                LAST_POS.put(p.getUuid(), cur);
            }
            LAST_POS.keySet().removeIf(id -> server.getPlayerManager().getPlayer(id) == null);
            PENDING.keySet().removeIf(id -> server.getPlayerManager().getPlayer(id) == null);
        } catch (Throwable ignored) {
        }
    }

    /** Если игрок уже несётся быстро (клиентский предикт) — берём его текущую скорость как серверную. */
    private static boolean adoptIfFast(ServerPlayerEntity player, Vec3d prev, Vec3d cur) {
        double dx = cur.x - prev.x;
        double dz = cur.z - prev.z;
        if (Math.sqrt(dx * dx + dz * dz) <= 1.1) return false;
        double vy = Math.max(cur.y - prev.y, player.isOnGround() ? 0.42 : 0.22);
        player.setVelocity(dx, vy, dz);
        player.velocityModified = true;
        player.fallDistance = 0F;
        return true;
    }

    /** Полный серверный рывок по взгляду (команда из чата / если предикта не было). */
    private static void applyFull(ServerPlayerEntity player) {
        Vec3d look = player.getRotationVec(1.0f);
        Vec3d horiz = new Vec3d(look.x, 0, look.z);
        if (horiz.lengthSquared() < 1e-6) horiz = Vec3d.fromPolar(0, player.getYaw());
        horiz = horiz.normalize();
        double speed = 1.9; // блоков/тик ~ 38 б/с: ~15 блоков плавным рывком
        double vy = player.getVelocity().y;
        double newY = player.isOnGround() ? 0.42 : Math.max(vy, 0.22);
        player.setVelocity(horiz.x * speed, newY, horiz.z * speed);
        player.velocityModified = true;
        player.fallDistance = 0F;
    }

    /** Попытка дэша. true — рывок сделан. */
    public static boolean tryDash(ServerPlayerEntity player) {
        long now = player.getServer().getTicks();
        Long last = LAST_DASH.get(player.getUuid());
        if (last != null && now - last < DASH_CD_TICKS) return false;
        LAST_DASH.put(player.getUuid(), now);

        Vec3d cur = player.getPos();
        Vec3d prev = LAST_POS.get(player.getUuid());
        if (prev != null && adoptIfFast(player, prev, cur)) {
            LAST_POS.put(player.getUuid(), cur);
            return true;
        }
        // предикт ещё не дошёл в пакетах движения: onServerTick подхватит скорость клиента,
        // а если её не будет (команда из чата) — даст полный рывок через 3 тика
        PENDING.put(player.getUuid(), now + 3);
        return true;
    }

    /** Клик звездой заточки (star_s/star_b) по оружию в другой руке. */
    public static ActionResult onUseItem(PlayerEntity player, World world, Hand hand) {
        ItemStack used = player.getStackInHand(hand);
        if (world.isClient()) return ActionResult.PASS;
        if (!(player instanceof ServerPlayerEntity sp)) return ActionResult.PASS;

        Hand other = hand == Hand.MAIN_HAND ? Hand.OFF_HAND : Hand.MAIN_HAND;
        ItemStack otherStack = player.getStackInHand(other);
        if (!isSharpener(used) || !isEnhanceable(otherStack)) return ActionResult.PASS;

        String cmd = "execute as @e[uuid=" + sp.getUuid() + "] run function eiv2:enhance_start";
        if (other == Hand.MAIN_HAND) {
            // оружие уже в главной руке — enhance/start работает по mainhand, звезда подхватится из offhand/инвентаря
            Eiv2Spawn.runSilent(sp.getServer(), cmd);
        } else {
            // оружие в левой руке: переносим в главную, точим, возвращаем обратно
            swapHands(sp);
            Eiv2Spawn.runSilent(sp.getServer(), cmd);
            swapHands(sp);
        }
        return ActionResult.SUCCESS;
    }

    private static void swapHands(ServerPlayerEntity p) {
        var inv = p.getInventory();
        ItemStack tmp = inv.getStack(inv.selectedSlot);
        inv.setStack(inv.selectedSlot, inv.getStack(40));
        inv.setStack(40, tmp);
    }

    private static NbtCompound customData(ItemStack s) {
        if (s == null || s.isEmpty()) return new NbtCompound();
        NbtComponent c = s.getOrDefault(DataComponentTypes.CUSTOM_DATA, NbtComponent.DEFAULT);
        return c == null ? new NbtCompound() : c.copyNbt();
    }

    private static boolean isSharpener(ItemStack s) {
        String id = customData(s).getString("e2_item");
        return "star_s".equals(id) || "star_b".equals(id);
    }

    private static boolean isEnhanceable(ItemStack s) {
        return customData(s).contains("e2_enh");
    }
}
