package phobias.client;

import net.fabricmc.api.ClientModInitializer;
import net.minecraft.client.font.TextRenderer;
import net.minecraft.client.gui.DrawContext;
import net.minecraft.client.option.KeyBinding;
import phobias.Phobia;

import java.util.ArrayList;
import java.util.List;

/**
 * Client side: backtick (`) toggles the phobia list overlay (HUD).
 * The list contents are synced from the server (marker chat messages are
 * intercepted by ChatHudMixin and never shown).
 */
public class PhobiasClient implements ClientModInitializer {
    // GLFW_KEY_GRAVE_ACCENT ('`' / '~') = 96
    public static final int TOGGLE_KEY_CODE = 96;

    public static KeyBinding toggleKey;
    public static boolean showHud = false;
    public static final List<String> phobiaIds = new ArrayList<String>();

    @Override
    public void onInitializeClient() {
        toggleKey = new KeyBinding("key.phobias.toggle", TOGGLE_KEY_CODE, "key.categories.phobias");
    }

    public static void onClientTick() {
        if (toggleKey != null) {
            while (toggleKey.wasPressed()) {
                showHud = !showHud;
            }
        }
    }

    public static void setPhobiaIds(String csv) {
        phobiaIds.clear();
        if (csv == null || csv.isEmpty()) {
            return;
        }
        String[] parts = csv.split(",");
        for (int i = 0; i < parts.length; i++) {
            String s = parts[i].trim();
            if (!s.isEmpty()) {
                phobiaIds.add(s);
            }
        }
    }

    public static void renderHud(DrawContext ctx, TextRenderer tr) {
        if (!showHud || ctx == null || tr == null) {
            return;
        }
        List<String> lines = new ArrayList<String>();
        lines.add("Phobias (" + phobiaIds.size() + "/30)");
        for (String id : phobiaIds) {
            Phobia p = Phobia.fromId(id);
            lines.add(p != null ? p.getDisplayName() : id);
        }
        if (phobiaIds.isEmpty()) {
            lines.add("None yet. New phobia every 5 minutes.");
        }
        int maxW = 0;
        for (String line : lines) {
            int w = tr.getWidth(line);
            if (w > maxW) maxW = w;
        }
        int x = 8;
        int y = 8;
        int w = maxW + 12;
        int h = lines.size() * (tr.fontHeight + 2) + 8;
        ctx.fill(x, y, x + w, y + h, 0xB0000000);
        int ly = y + 5;
        for (String line : lines) {
            ctx.drawText(tr, line, x + 6, ly, 0xFFFFFF, true);
            ly += tr.fontHeight + 2;
        }
    }
}
