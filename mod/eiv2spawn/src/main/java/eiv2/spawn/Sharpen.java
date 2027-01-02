package eiv2.spawn;

import net.minecraft.component.DataComponentTypes;
import net.minecraft.component.type.AttributeModifiersComponent;
import net.minecraft.component.type.LoreComponent;
import net.minecraft.component.type.NbtComponent;
import net.minecraft.component.type.AttributeModifierSlot;
import net.minecraft.entity.attribute.EntityAttributeModifier;
import net.minecraft.particle.ParticleTypes;
import net.minecraft.item.ItemStack;
import net.minecraft.nbt.NbtCompound;
import net.minecraft.registry.Registries;
import net.minecraft.scoreboard.ScoreHolder;
import net.minecraft.screen.ScreenHandler;
import net.minecraft.screen.slot.Slot;
import net.minecraft.server.network.ServerPlayerEntity;
import net.minecraft.sound.SoundCategory;
import net.minecraft.sound.SoundEvents;
import net.minecraft.text.Text;
import net.minecraft.util.Formatting;
import net.minecraft.util.Identifier;

import java.util.ArrayList;
import java.util.List;
import java.util.Random;
import java.util.function.Consumer;

/**
 * Заточка звёздами — целиком в моде (датапак заточку больше НЕ делает):
 * игрок берёт звезду и жмёт ЛКМ по предмету. В инвентаре клик перехватывает
 * InventorySharpenMixin (звезда на курсоре), в мире — звезда в главной руке +
 * предмет в левой (Eiv2SpawnClient). Дальше клиент шлёт /eiv2sharpen, здесь всё
 * перепроверяется на сервере: предмет, звезда, монеты (скорборд e2_money), бросок.
 * Успех — уровень +1 (статы пересчитаны по тем же формулам, что comp_item в gen_eiv2.py);
 * провал с обычной звездой — предмет уничтожен; с благословенной — предмет цел, уровень −1.
 */
public class Sharpen {
    /** Шансы успеха по переходам +0→+1 … +9→+10. */
    public static final int[] CHANCE = {85, 78, 70, 60, 50, 42, 34, 26, 18, 12};
    private static final Random RNG = new Random();

    public static NbtCompound customData(ItemStack s) {
        if (s == null || s.isEmpty()) return new NbtCompound();
        NbtComponent c = s.getOrDefault(DataComponentTypes.CUSTOM_DATA, NbtComponent.DEFAULT);
        return c == null ? new NbtCompound() : c.copyNbt();
    }

    /** -1 — не звезда; 0 — обычная (star_s); 1 — благословенная (star_b). */
    public static int starKind(ItemStack s) {
        if (s == null || s.isEmpty()) return -1;
        String id = customData(s).getString("e2_item");
        if ("star_s".equals(id)) return 0;
        if ("star_b".equals(id)) return 1;
        return -1;
    }

    /** Затачиваемая вещь Эйвары (датапак метит боевые вещи e2_gear; щит не точится). */
    public static boolean isEnhanceable(ItemStack s) {
        if (s == null || s.isEmpty()) return false;
        NbtCompound cd = customData(s);
        if (!cd.getBoolean("e2_gear")) return false;
        return !"shield_t1".equals(cd.getString("e2_item"));
    }

    // ---------- вход из команд ----------

    /** Инвентарный клик: звезда на курсоре (kind), цель — слот handler-а. */
    public static boolean sharpenGui(ServerPlayerEntity player, int slotId, int kind) {
        try {
            ScreenHandler handler = player.currentScreenHandler;
            if (handler == null || slotId < 0 || slotId >= handler.slots.size()) return false;
            if (starKind(handler.getCursorStack()) != kind) return false;
            Slot slot = handler.getSlot(slotId);
            ItemStack target = slot.getStack();
            if (!isEnhanceable(target)) return false;
            boolean ok = sharpen(player, target, kind, () -> {
                ItemStack c = handler.getCursorStack();
                if (c.getCount() <= 1) handler.setCursorStack(ItemStack.EMPTY);
                else c.decrement(1);
            }, s -> slot.setStack(s));
            handler.sendContentUpdates();
            return ok;
        } catch (Throwable ignored) {
            return false;
        }
    }

    /** Мировой клик: звезда в главной руке, предмет в левой. */
    public static boolean sharpenHand(ServerPlayerEntity player, int kind) {
        try {
            ItemStack main = player.getMainHandStack();
            if (starKind(main) != kind) return false;
            ItemStack off = player.getOffHandStack();
            if (!isEnhanceable(off)) return false;
            boolean ok = sharpen(player, off, kind, () -> main.decrement(1),
                    s -> player.getInventory().setStack(40, s));
            player.getInventory().markDirty();
            return ok;
        } catch (Throwable ignored) {
            return false;
        }
    }

    // ---------- ядро ----------

    private static boolean sharpen(ServerPlayerEntity player, ItemStack target, int kind,
                                   Runnable consumeStar, Consumer<ItemStack> setTarget) {
        int lvl = customData(target).getInt("e2_enh");
        if (lvl < 0 || lvl >= 10) {
            msg(player, "Предел заточки +10.", Formatting.RED);
            return false;
        }
        int cost = 10 + 15 * lvl;
        int money = getMoney(player);
        if (money < cost) {
            msg(player, "Не хватает монет на заточку (нужно " + cost + ").", Formatting.RED);
            return false;
        }
        // все проверки пройдены: монеты и звезда списываются ДО броска
        setMoney(player, money - cost);
        consumeStar.run();

        int roll = 1 + RNG.nextInt(100);
        if (roll <= CHANCE[lvl]) {
            applyLevel(target, lvl + 1);
            msg(player, "✔ Заточка успешна! Предмет теперь +" + (lvl + 1) + ".", Formatting.GREEN);
            fx(player, lvl + 1, true); // v85: частицы + звук по уровню (как на Cristalix)
            return true;
        }
        if (kind == 1) {
            // благословенная звезда: предмет не ломается, теряет 1 уровень
            if (lvl > 0) {
                applyLevel(target, lvl - 1);
                msg(player, "🛡 Благословенная звезда спасла предмет: заточка −1 (теперь +" + (lvl - 1) + ").", Formatting.GOLD);
            } else {
                msg(player, "🛡 Предмет уцелел (заточка уже +0, падать некуда).", Formatting.GOLD);
            }
            fx(player, Math.max(0, lvl - 1), false);
            player.getWorld().playSound(null, player.getX(), player.getY(), player.getZ(), SoundEvents.BLOCK_ANVIL_LAND, SoundCategory.MASTER, 0.5f, 0.8f);
            return true;
        }
        fx(player, lvl, false);
        setTarget.accept(ItemStack.EMPTY);
        msg(player, "💥 Предмет сломался при заточке!", Formatting.RED);
        player.getWorld().playSound(null, player.getX(), player.getY(), player.getZ(), SoundEvents.ENTITY_ITEM_BREAK, SoundCategory.MASTER, 0.7f, 1.0f);
        return true;
    }

    /** v85: визуал заточки в духе Cristalix/Azerus — вспышка частиц, тон звука растёт с уровнем, на +7 тотем. */
    private static void fx(ServerPlayerEntity player, int newLvl, boolean success) {
        try {
            var world = player.getServerWorld();
            double x = player.getX(), y = player.getY() + 1.2, z = player.getZ();
            if (success) {
                world.spawnParticles(ParticleTypes.END_ROD, x, y, z, 24, 0.4, 0.6, 0.4, 0.05);
                world.spawnParticles(ParticleTypes.ENCHANTED_HIT, x, y, z, 30, 0.6, 0.8, 0.6, 0.1);
                if (newLvl >= 7) {
                    world.spawnParticles(ParticleTypes.TOTEM_OF_UNDYING, x, y, z, 20, 0.5, 0.5, 0.5, 0.1);
                }
                float pitch = Math.min(2.0f, 1.25f + newLvl * 0.07f);
                world.playSound(null, x, y, z, SoundEvents.ENTITY_PLAYER_LEVELUP, SoundCategory.MASTER, 0.7f, pitch);
            } else {
                world.spawnParticles(ParticleTypes.SMOKE, x, y, z, 18, 0.3, 0.4, 0.3, 0.05);
                world.spawnParticles(ParticleTypes.CRIT, x, y, z, 10, 0.4, 0.4, 0.4, 0.08);
            }
        } catch (Throwable ignored) {
        }
    }

    private static void msg(ServerPlayerEntity player, String text, Formatting color) {
        player.sendMessage(Text.literal(text).formatted(color), false);
    }

    private static int getMoney(ServerPlayerEntity p) {
        try {
            var board = p.getServer().getScoreboard();
            var obj = board.getNullableObjective("e2_money");
            if (obj == null) return 0;
            var sc = board.getScore(ScoreHolder.fromName(p.getName().getString()), obj);
            return sc == null ? 0 : sc.getScore();
        } catch (Throwable ignored) {
            return 0;
        }
    }

    private static void setMoney(ServerPlayerEntity p, int v) {
        try {
            var board = p.getServer().getScoreboard();
            var obj = board.getNullableObjective("e2_money");
            if (obj == null) return;
            board.getOrCreateScore(ScoreHolder.fromName(p.getName().getString()), obj, true).setScore(v);
        } catch (Throwable ignored) {
        }
    }

    // ---------- пересчёт предмета на новый уровень (те же формулы, что comp_item) ----------

    static void applyLevel(ItemStack target, int newLvl) {
        NbtCompound cd = customData(target);
        String iid = cd.getString("e2_item");
        int curLvl = cd.getInt("e2_enh");
        double cf = 1 + 0.12 * curLvl;

        // базовые статы: из e2_b* (новые вещи) или обратным пересчётом (старые)
        int bdp = base(cd, "e2_bdp", pyRound(cd.getInt("e2_dp") / cf));
        int bdm = base(cd, "e2_bdm", pyRound(cd.getInt("e2_dm") / cf));
        int bpar = base(cd, "e2_bpar", pyRound(cd.getInt("e2_par") / cf));
        int bmarm = base(cd, "e2_bmarm", pyRound(cd.getInt("e2_marm") / cf));
        int bhp = base(cd, "e2_bhp", pyRound(cd.getInt("e2_hp") / (1 + 0.10 * curLvl)));
        int bres = base(cd, "e2_bres", cd.getInt("e2_res") - (curLvl >= 4 ? 1 : 0));
        int bcrit = base(cd, "e2_bcrit", cd.getInt("e2_crit") - curLvl / 3);
        int bvamp = base(cd, "e2_bvamp", cd.getInt("e2_vamp") - curLvl / 3);

        double f = 1 + 0.12 * newLvl;
        int dp = pyRound(bdp * f), dm = pyRound(bdm * f);
        int par = pyRound(bpar * f), marm = pyRound(bmarm * f);
        int hp = bhp == 0 ? 0 : pyRound(bhp * (1 + 0.10 * newLvl));
        int res = bres + (newLvl >= 4 ? 1 : 0);
        int crit = bcrit + newLvl / 3;
        int vamp = bvamp + newLvl / 3;

        cd.putInt("e2_enh", newLvl);
        cd.putInt("e2_dp", dp); cd.putInt("e2_dm", dm);
        cd.putInt("e2_par", par); cd.putInt("e2_marm", marm);
        cd.putInt("e2_res", res); cd.putInt("e2_crit", crit);
        cd.putInt("e2_vamp", vamp); cd.putInt("e2_hp", hp);
        cd.putInt("e2_bdp", bdp); cd.putInt("e2_bdm", bdm);
        cd.putInt("e2_bpar", bpar); cd.putInt("e2_bmarm", bmarm);
        cd.putInt("e2_bhp", bhp); cd.putInt("e2_bres", bres);
        cd.putInt("e2_bcrit", bcrit); cd.putInt("e2_bvamp", bvamp);
        target.set(DataComponentTypes.CUSTOM_DATA, NbtComponent.of(cd));
        // v85: чар-свечение на заточенном предмете (как на Cristalix)
        try { target.set(DataComponentTypes.ENCHANTMENT_GLINT_OVERRIDE, newLvl > 0); } catch (Throwable ignored) { }

        // имя: «… +N»
        try {
            Text name = target.get(DataComponentTypes.CUSTOM_NAME);
            if (name != null) {
                String plain = stripPlus(name.getString());
                String nn = newLvl > 0 ? plain + " +" + newLvl : plain;
                target.set(DataComponentTypes.CUSTOM_NAME, Text.literal(nn).setStyle(name.getStyle()));
            }
        } catch (Throwable ignored) {
        }

        // описание: строки статов и «⬆ Заточка»
        try {
            LoreComponent lore = target.get(DataComponentTypes.LORE);
            if (lore != null) {
                List<Text> lines = new ArrayList<>();
                boolean hasEnh = false;
                for (Text t : lore.lines()) {
                    String p = t.getString();
                    Text nt = t;
                    if (p.startsWith("⚔ Физ. урон:")) nt = withText(t, "⚔ Физ. урон: " + fmtTenths(dp));
                    else if (p.startsWith("✦ Маг. урон:")) nt = withText(t, "✦ Маг. урон: " + fmtTenths(dm));
                    else if (p.startsWith("💥 Крит:")) nt = withText(t, "💥 Крит: " + crit + "%");
                    else if (p.startsWith("🩸 Вампиризм:")) nt = withText(t, "🩸 Вампиризм: " + vamp + "%");
                    else if (p.startsWith("🛡 Физ. броня:")) nt = withText(t, "🛡 Физ. броня: +" + par);
                    else if (p.startsWith("🔮 Маг. броня:")) nt = withText(t, "🔮 Маг. броня: +" + marm);
                    else if (p.startsWith("✺ Сопротивление:")) nt = withText(t, "✺ Сопротивление: +" + res);
                    else if (p.startsWith("❤ Здоровье:")) nt = withText(t, "❤ Здоровье: +" + hp);
                    else if (p.startsWith("⬆ Заточка:")) {
                        hasEnh = true;
                        nt = withText(t, "⬆ Заточка: +" + newLvl);
                    }
                    lines.add(nt);
                }
                if (!hasEnh && newLvl > 0) {
                    lines.add(Text.literal("⬆ Заточка: +" + newLvl).formatted(Formatting.GOLD));
                }
                target.set(DataComponentTypes.LORE, new LoreComponent(lines));
            }
        } catch (Throwable ignored) {
        }

        // ванильные модификаторы атаки (только если уже были и вещь — оружие)
        try {
            if (target.get(DataComponentTypes.ATTRIBUTE_MODIFIERS) != null && isWeapon(iid)) {
                var ref = Registries.ATTRIBUTE.getEntry(Identifier.of("minecraft", "attack_damage")).orElse(null);
                var refSpd = Registries.ATTRIBUTE.getEntry(Identifier.of("minecraft", "attack_speed")).orElse(null); // v107: единая скорость оружия
                if (ref != null && refSpd != null) {
                    var comp = AttributeModifiersComponent.builder()
                            .add(ref, new EntityAttributeModifier(Identifier.of("e2", iid + "_atk"), dp / 10.0 - 1, EntityAttributeModifier.Operation.ADD_VALUE), AttributeModifierSlot.MAINHAND)
                            .add(ref, new EntityAttributeModifier(Identifier.of("e2", iid + "_mag"), dm / 10.0, EntityAttributeModifier.Operation.ADD_VALUE), AttributeModifierSlot.MAINHAND)
                            .add(refSpd, new EntityAttributeModifier(Identifier.of("e2", iid + "_spd"), -2.4, EntityAttributeModifier.Operation.ADD_VALUE), AttributeModifierSlot.MAINHAND) // v107
                            .build();
                    target.set(DataComponentTypes.ATTRIBUTE_MODIFIERS, comp);
                }
            }
        } catch (Throwable ignored) {
        }
    }

    private static int base(NbtCompound cd, String key, int derived) {
        return cd.contains(key) ? cd.getInt(key) : derived;
    }

    private static boolean isWeapon(String iid) {
        return iid.startsWith("sword_") || iid.startsWith("axe_") || iid.startsWith("wand_")
                || iid.startsWith("staff_") || iid.equals("scep_t2");
    }

    /** Округление как python round(): half-to-even (важно для совпадения с comp_item). */
    static int pyRound(double v) {
        long fl = (long) Math.floor(v);
        double frac = v - fl;
        if (frac < 0.5) return (int) fl;
        if (frac > 0.5) return (int) fl + 1;
        return fl % 2 == 0 ? (int) fl : (int) fl + 1;
    }

    private static String fmtTenths(int t) {
        if (t % 10 == 0) return String.valueOf(t / 10);
        return (t / 10) + "." + Math.abs(t % 10);
    }

    private static Text withText(Text old, String s) {
        return Text.literal(s).setStyle(old.getStyle());
    }

    private static String stripPlus(String plain) {
        int i = plain.lastIndexOf(" +");
        if (i < 0) return plain;
        String tail = plain.substring(i + 2);
        if (tail.isEmpty()) return plain;
        for (int k = 0; k < tail.length(); k++) {
            if (!Character.isDigit(tail.charAt(k))) return plain;
        }
        return plain.substring(0, i);
    }
}
