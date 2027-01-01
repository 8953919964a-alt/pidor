package eiv2.spawn.mixin;

import eiv2.spawn.AzerusHud;
import net.minecraft.client.MinecraftClient;
import net.minecraft.client.gui.DrawContext;
import net.minecraft.client.gui.screen.ingame.InventoryScreen;
import net.minecraft.client.gui.screen.ingame.HandledScreen;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;

/**
 * Инвентарь и HUD — одна панель: окно инвентаря перекрашивается в цвет HUD-панели
 * (модель игрока и стрелку крафта не трогаем), а панель статов рисуется вплотную под окном.
 */
@Mixin(HandledScreen.class)
public abstract class InventoryScreenMixin {
    private static final int COL_BG = 0xFF101418;     // тот же цвет, что COL_BG/COL_BG_SOLID в AzerusHud
    private static final int COL_BORDER = 0xFF46566B; // тот же, что COL_BORDER в AzerusHud

    // v79: TAIL в drawBackground не находится (другие моды) — целимся в вызов drawBackground из render, после него, до слотов
    @Inject(method = "render", at = @At(value = "INVOKE", target = "Lnet/minecraft/client/gui/screen/ingame/HandledScreen;drawBackground(Lnet/minecraft/client/gui/DrawContext;FII)V", shift = At.Shift.AFTER))
    private void eiv2$repaint(DrawContext context, int mouseX, int mouseY, float delta, CallbackInfo ci) {
        try {
            // drawBackground живёт в HandledScreen и наследуется всеми окнами — красим только инвентарь
            if (!((Object) this instanceof InventoryScreen)) return;
            MinecraftClient client = MinecraftClient.getInstance();
            if (client == null || client.player == null) return;
            int sw = context.getScaledWindowWidth(), sh = context.getScaledWindowHeight();
            int x = (sw - 176) / 2, y = (sh - 166) / 2;

            // рамка окна в цвете HUD
            context.fill(x - 1, y - 1, x + 177, y + 167, COL_BORDER);
            // фон вокруг модели игрока (rect модели не заливаем) и вокруг стрелки крафта
            context.fill(x, y, x + 176, y + 6, COL_BG);
            context.fill(x, y + 6, x + 22, y + 80, COL_BG);
            context.fill(x + 80, y + 6, x + 176, y + 30, COL_BG);
            context.fill(x + 80, y + 47, x + 176, y + 80, COL_BG);
            context.fill(x + 80, y + 30, x + 112, y + 47, COL_BG);
            context.fill(x + 136, y + 30, x + 176, y + 47, COL_BG);
            context.fill(x, y + 80, x + 176, y + 166, COL_BG);

            // панель статов вплотную под окном — общая граница, один блок
            int bw = 236, bh = 58;
            int bx = sw / 2 - bw / 2;
            int by = Math.min(y + 166 + 1, Math.max(0, sh - bh - 2));
            AzerusHud.drawMainPanel(context, client, bx, by, bw, bh, false, sw, sh);
        } catch (Throwable ignored) {
        }
    }
}
