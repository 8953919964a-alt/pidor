package eiv2.spawn;

import net.minecraft.server.network.ServerPlayerEntity;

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
 *  - заточка кликом — в Sharpen.java (ЛКМ звездой по предмету).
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

}
