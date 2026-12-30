package eiv2.spawn;

import net.minecraft.component.DataComponentTypes;
import net.minecraft.component.type.NbtComponent;
import net.minecraft.entity.player.PlayerEntity;
import net.minecraft.item.ItemStack;
import net.minecraft.nbt.NbtCompound;
import net.minecraft.server.network.ServerPlayerEntity;
import net.minecraft.util.Hand;
import net.minecraft.util.ActionResult;
import net.minecraft.world.World;

import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.UUID;

/**
 * Способности игрока поверх датапака:
 *  - дэш на F (команда /eiv2dash от клиента): рывок вперёд ~15 блоков, кулдаун 2 секунды.
 *    Импульс ставит ТОЛЬКО клиент (предикт в Eiv2SpawnClient); сервер скорость не трогает
 *    вообще — раньше applyFull/adopt поверх клиентского предикта давали второй рывок.
 *    Сервер только держит кулдаун (антиспам команды).
 *  - заточка кликом: ПКМ звездой заточки по оружию Эйвары в другой руке —
 *    вся математика заточки остаётся в датапаке (eiv2:enhance_start).
 */
public class DashSharpen {
    private static final Map<UUID, Long> LAST_DASH = new HashMap<>();
    private static final long DASH_CD_TICKS = 40;

    /** Чистим старые записи кулдауна (скорость сервер больше не ставит). */
    public static void onServerTick(net.minecraft.server.MinecraftServer server) {
        try {
            long now = server.getTicks();
            Iterator<Map.Entry<UUID, Long>> it = LAST_DASH.entrySet().iterator();
            while (it.hasNext()) {
                if (now - it.next().getValue() > 1200) it.remove();
            }
        } catch (Throwable ignored) {
        }
    }

    /** Попытка дэша. true — команда принята (кулдаун пройден). Скорость НЕ меняем: это делает клиент. */
    public static boolean tryDash(ServerPlayerEntity player) {
        long now = player.getServer().getTicks();
        Long last = LAST_DASH.get(player.getUuid());
        if (last != null && now - last < DASH_CD_TICKS) return false;
        LAST_DASH.put(player.getUuid(), now);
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

        String cmd = "function eiv2:enhance_start";
        if (other == Hand.MAIN_HAND) {
            // оружие уже в главной руке — enhance/start работает по mainhand, звезда подхватится из offhand/инвентаря
            try { sp.getServer().getCommandManager().executeWithPrefix(sp.getCommandSource().withLevel(4).withSilent(), cmd); } catch (Throwable ignored) { }
        } else {
            // оружие в левой руке: переносим в главную, точим, возвращаем обратно
            swapHands(sp);
            try { sp.getServer().getCommandManager().executeWithPrefix(sp.getCommandSource().withLevel(4).withSilent(), cmd); } catch (Throwable ignored) { }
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
