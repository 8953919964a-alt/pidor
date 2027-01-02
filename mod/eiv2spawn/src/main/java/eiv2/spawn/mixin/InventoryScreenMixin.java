package eiv2.spawn.mixin;

import eiv2.spawn.AzerusHud;
import net.minecraft.client.MinecraftClient;
import net.minecraft.client.gui.DrawContext;
import net.minecraft.client.gui.screen.ingame.InventoryScreen;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;

/**
 * Инвентарь и HUD — одна панель: окно инвентаря перекрашивается в цвет HUD-панели
 * (модель игрока и стрелку крафта не трогаем), а панель статов рисуется вплотную под окном.
 */
@Mixin(InventoryScreen.class)
public abstract class InventoryScreenMixin {
    private static final int COL_BG = 0xFF101418;     // тот же цвет, что COL_BG/COL_BG_SOLID в AzerusHud
    private static final int COL_BORDER = 0xFF46566B; // тот же, что COL_BORDER в AzerusHud

    // v80: drawBackground конкретный только в InventoryScreen (в HandledScreen он абстрактный — TAIL там не существует, а INVOKE из render не находится).
    // require=0: косметика не должна ронять игру, если цель не найдётся в чужой сборке.
    @Inject(method = "drawBackground", at = @At("TAIL"), require = 0)
    private void eiv2$repaint(DrawContext context, float delta, int mouseX, int mouseY, CallbackInfo ci) {
        try {
            // цель — конкретный InventoryScreen.drawBackground, TAIL после ванильной текстуры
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
            // v86: если курсор у нижнего края окна и на нём предмет — тултип нарисуется поверх
            // панели и залезает на цифры HUD; в этот кадр панель не рисуем (подсказка важнее)
            boolean hoverItem = false;
            try {
                var slot = ((HandledScreenAccessor) (Object) this).getFocusedSlot();
                hoverItem = slot != null && !slot.getStack().isEmpty() && mouseY > by - 80;
            } catch (Throwable ignored) { }
            if (!hoverItem) AzerusHud.drawMainPanel(context, client, bx, by, bw, bh, false, sw, sh);
        } catch (Throwable ignored) {
        }
    }
}
