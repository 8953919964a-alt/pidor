package phobias;

/**
 * The 30 phobias from OddSense "Phobias" (recreated for Minecraft 1.21.4).
 * Descriptions match the official project page.
 */
public enum Phobia {
    ARACHNOPHOBIA("arachnophobia", "Arachnophobia", "Spiders that target you move at Speed X"),
    AQUAPHOBIA("aquaphobia", "Aquaphobia", "Water burns you like lava"),
    ACROPHOBIA("acrophobia", "Acrophobia", "You fall 2.5 times faster"),
    PYROPHOBIA("pyrophobia", "Pyrophobia", "Fire always catches you for the entire burn time"),
    NECROPHOBIA("necrophobia", "Necrophobia", "Undead mobs deal 2x damage"),
    CLAUSTRPOHOBIA("claustrophobia", "Claustrophobia", "Tight spaces give you Mining Fatigue and Weakness"),
    SITOPHOBIA("sitophobia", "Sitophobia", "Eating and drinking take twice as long"),
    AUROPHOBIA("aurophobia", "Aurophobia", "Carrying gold damages you"),
    CHIROPTOPHOBIA("chiroptophobia", "Chiroptophobia", "Bats hunt you down"),
    MYSOPHOBIA("mysophobia", "Mysophobia", "Random items turn into dirt"),
    ANATIDAEPHOBIA("anatidaephobia", "Anatidaephobia", "A duck watches you"),
    ACHLUOPHOBIA("achluophobia", "Achluophobia", "In total darkness you can barely see"),
    APHENPHOSMPHOBIA("aphenphosmphobia", "Aphenphosmphobia", "Touching any mob launches you away"),
    NOSOPHOBIA("nosophobia", "Nosophobia", "Negative effects are one level stronger"),
    BATRACHOPHOBIA("batrachophobia", "Batrachophobia", "An immortal frog hunts you forever"),
    HEPTADECAPHOBIA("heptadecaphobia", "Heptadecaphobia", "Stacks are limited to 17"),
    HELIOPHOBIA("heliophobia", "Heliophobia", "Sunlight sets you on fire"),
    MAGEIROCOPHOBIA("mageirocophobia", "Mageirocophobia", "Using a furnace makes it explode"),
    TRYPOPHOBIA("trypophobia", "Trypophobia", "Holes to the void spawn near you"),
    VESTIPHOBIA("vestiphobia", "Vestiphobia", "Wearing armor makes you lose max health"),
    KOUMPOUNOPHOBIA("koumpounophobia", "Koumpounophobia", "Seeing a button teleports you randomely"),
    PHOBOPHOBIA("phobophobia", "Phobophobia", "You grow bigger the more phobias you have"),
    BOVINOPHOBIA("bovinophobia", "Bovinophobia", "All cows try to kill you"),
    ICHTHYOPHOBIA("ichthyophobia", "Ichthyophobia", "All fish try to kill you"),
    ATAXOPHOBIA("ataxophobia", "Ataxophobia", "Your inventory rearranges itself constantly"),
    ALGOPHOBIA("algophobia", "Algophobia", "Taking damage makes your camera do a barrel roll"),
    ASTAPHOBIA("astraphobia", "Astraphobia", "Constant storming, and you are more likely to be struck by lightning"),
    DECIDOPHOBIA("decidophobia", "Decidophobia", "Leaving a menu screen open too long makes you explode"),
    TACHOPHOBIA("tachophobia", "Tachophobia", "You cannot sprint"),
    SIDERODROMOPHOBIA("siderodromophobia", "Siderodromophobia", "TNT minecarts fall on you");

    private final String id;
    private final String displayName;
    private final String description;

    Phobia(String id, String displayName, String description) {
        this.id = id;
        this.displayName = displayName;
        this.description = description;
    }

    public String getId() {
        return id;
    }

    public String getDisplayName() {
        return displayName;
    }

    public String getDescription() {
        return description;
    }

    public static Phobia fromId(String s) {
        if (s == null) {
            return null;
        }
        String t = s.trim().toLowerCase();
        for (Phobia p : values()) {
            if (p.id.equals(t) || p.displayName.toLowerCase().equals(t)
                    || p.displayName.toLowerCase().replace(" ", "").equals(t)) {
                return p;
            }
        }
        return null;
    }
}
