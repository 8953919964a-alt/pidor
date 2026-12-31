package eiv2.spawn;

import net.minecraft.server.MinecraftServer;
import net.minecraft.server.network.ServerPlayerEntity;
import net.minecraft.text.Text;
import net.minecraft.util.Formatting;

/**
 * v77: прогресс текущего квеста в Java (бывшая quest_progress датапака).
 * +1 к e2_qprog за цель; при выполнении — сообщение и звук.
 */
public class QuestProgress {
    public static void credit(MinecraftServer server, ServerPlayerEntity p) {
        if (p == null) return;
        int need = PlayerStats.getScore(server, p, "e2_qneed");
        if (need <= 0) return;
        int prog = PlayerStats.getScore(server, p, "e2_qprog") + 1;
        PlayerStats.setScore(server, p, "e2_qprog", prog);
        if (prog >= need) {
            p.sendMessage(Text.literal("✔ Цель квеста выполнена! Возвращайся к Старейшине.")
                    .formatted(Formatting.GREEN, Formatting.BOLD), false);
            Eiv2Spawn.runSilent(server, "playsound minecraft:ui.toast.challenge_complete master " + p.getName().getString());
        }
    }
}
