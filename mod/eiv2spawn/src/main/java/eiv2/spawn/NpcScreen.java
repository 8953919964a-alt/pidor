package eiv2.spawn;

import net.minecraft.client.MinecraftClient;
import net.minecraft.client.gui.DrawContext;
import net.minecraft.client.gui.screen.Screen;
import net.minecraft.item.ItemStack;
import net.minecraft.registry.Registries;
import net.minecraft.text.Text;
import net.minecraft.util.Formatting;
import net.minecraft.util.Identifier;

import java.util.ArrayList;
import java.util.List;

/**
 * v86: кастомный клиентский экран NPC в стиле журнала квестов (вместо сундучного GUI,
 * кнопки которого у игрока не нажимались). Состояние читается из скорбордов
 * (e2_dlgnode/e2_page/e2_archsel ставит сервер в syncNpcScores), клики шлют
 * команду eiv2npc <role> slot<n> — серверный NpcManager выполняет действие.
 * Тексты диалогов/дейликов зеркалят серверные (NpcManager.drawDialogue/drawDailyPage).
 */
public class NpcScreen extends Screen {
    private static final int PANEL_W = 460;
    private static final int PANEL_H = 284;

    private final String role;
    private String lastKey = "";
    private boolean closeSent = false;
    private final List<Row> rows = new ArrayList<>();
    // v88: кнопки рисуются самими (стиль журнального HUD Cristalix), а не ванильной текстурой ButtonWidget
    private final List<Btn> btns = new ArrayList<>();

    private record Row(int x, int y, int w, int h, String action) { }

    private record Btn(int x, int y, int w, int h, String label, String action) { }

    private static final String[][] LORE_PAGES = {
            {
                    "Я — Млада, сказительница этого порта.",
                    "Много лет назад Залив был тихим, а город",
                    "— богатым: рыба, мельницы и дорога на",
                    "восток кормили весь берег Лощин.",
                    "Но однажды с глубины поднялась тварь —",
                    "и остальные пошли следом."
            },
            {
                    "Теперь за городом бродят стаи: топляки,",
                    "вепри, тростниковые твари — а вдали",
                    "стерегут боссы старой воды: Хранитель",
                    "Маяка, Хозяйка Глубин и прочие владыки.",
                    "Над всеми ними, в Бездне, — Сердце,"
            },
            {
                    "Что делать тебе, путник, расскажу прямо:",
                    "класс выбирай у Наставника Олафа,",
                    "меч точи у кузнеца Дурина, звёзды и",
                    "зелья бери у Ярины. Пачки тварей ждут",
                    "за городом. А первое дело — у Старейшины",
                    "Ульрика на площади. Иди с миром!"
            }
    };
    private static final int[] CRAFT_SLOTS = {9, 10, 11, 12, 13, 14, 15, 16, 17, 20, 21, 22, 23, 24, 25, 26};
    private static final int CRAFT_PER_PAGE = 12; // v96: синхронизировано с NpcManager.CRAFT_PER_PAGE
    private static final int ARCH_PER_PAGE = 14;  // v96: синхронизировано с NpcManager.ARCH_PER_PAGE
    private static final String[] BUY_IID = {"potion_hp", "scroll_square", "scroll_exit"};
    private static final int[] BUY_PRICE = {12, 40, 40};
    private static final int[] BUY_SLOT = {0, 3, 5};
    private static final String[] SELL_IID = {"lake_ore", "bay_flower", "lake_iron", "flower_essence", "pearl", "candle"};
    private static final int[] SELL_PRICE = {4, 3, 10, 9, 40, 35};

    public NpcScreen(String role) {
        super(Text.literal("NPC"));
        this.role = role;
    }

    private int px() { return (width - PANEL_W) / 2; }
    private int py() { return (height - PANEL_H) / 2; }

    private int sc(String o) {
        try { return AzerusHud.score(MinecraftClient.getInstance(), o); } catch (Throwable ex) { return 0; }
    }

    private int countItem(String iid) {
        try { return AzerusHud.countItem(MinecraftClient.getInstance(), iid); } catch (Throwable ex) { return 0; }
    }

    private void send(String action) {
        try {
            var nh = MinecraftClient.getInstance().getNetworkHandler();
            if (nh != null) nh.sendChatCommand("eiv2npc " + role + " " + action);
        } catch (Throwable ignored) { }
    }

    private void sendSlot(int slot) { send("slot" + slot); }

    @Override
    public void removed() {
        if (!closeSent) {
            closeSent = true;
            send("close");
        }
        super.removed();
    }

    @Override
    public boolean shouldPause() { return false; }

    // v82-стиль: без блюра фона
    @Override
    public void renderBackground(DrawContext context, int mouseX, int mouseY, float delta) { }

    private String npcName() {
        return switch (role) {
            case "elder" -> "Старейшина Ульрик";
            case "merchant" -> "Торговка Ярина";
            case "trainer" -> "Наставник Олаф";
            case "smith" -> "Кузнец Дурин";
            case "crafter" -> "Алхимик Ремиус";
            case "archivist" -> "Архивариус Таль";
            case "lorekeeper" -> "Сказительница Млада";
            default -> role;
        };
    }

    private String roleSubtitle() {
        return switch (role) {
            case "elder" -> "· задания";
            case "merchant" -> "· лавка";
            case "trainer" -> "· выбор класса";
            case "smith" -> "· заточка";
            case "crafter" -> "· крафты";
            case "archivist" -> "· бестиарий";
            case "lorekeeper" -> "· дела дня";
            default -> "";
        };
    }

    private Formatting npcColor() {
        return switch (role) {
            case "elder" -> Formatting.GOLD;
            case "merchant" -> Formatting.AQUA;
            case "trainer" -> Formatting.GREEN;
            case "smith" -> Formatting.RED;
            case "crafter" -> Formatting.LIGHT_PURPLE;
            case "archivist" -> Formatting.YELLOW;
            case "lorekeeper" -> Formatting.DARK_AQUA;
            default -> Formatting.WHITE;
        };
    }

    private String itemName(String iid) {
        String n = ItemData.NAMES.get(iid);
        return n != null ? n : iid;
    }

    private ItemStack iconStack(String iid) {
        try {
            String base = iid;
            String snbt = ItemData.SNBT.get(iid);
            if (snbt != null) base = snbt.contains("[") ? snbt.substring(0, snbt.indexOf('[')) : snbt;
            if (!base.contains(":")) base = "minecraft:" + base;
            var item = Registries.ITEM.get(Identifier.tryParse(base));
            if (item != null) return new ItemStack(item);
        } catch (Throwable ignored) { }
        return ItemStack.EMPTY;
    }

    private void drawIcon(DrawContext ctx, String iid, int x, int y) {
        ItemStack st = iconStack(iid);
        if (!st.isEmpty()) ctx.drawItem(st, x, y);
    }

    // ---------- диалоги (зеркало NpcManager.drawDialogue) ----------

    private String[] dialogueLines(int node) {
        return switch (node) {
            case 100 -> new String[]{"Площадь — сердце города, путник.", "Спрашивай о городе, о глубине", "или о деле у Млады."};
            case 101 -> new String[]{"Город живёт вокруг площади: Ярина торгует,", "Дурин точит, Олаф учит классу, Ремиус варит,", "Таль знает всех тварей, а Млада сказывает", "сказки в доме на востоке.", "За воротами — дороги и пачки тварей."};
            case 102 -> new String[]{"Дальше площади барьеры падают с боссов", "и сильных элиток. Три осколка отпирают", "врата к Архаэлю (902, 304).", "За ним — граница, а там и Сердце Бездны", "на дальнем юго-востоке (1340, -300)."};
            case 103 -> new String[]{"Ежедневные дела ведёт Млада в доме", "у площади (1005, 168).", "Каждый день — новое дело и награда.", "Я стар для беготни, но уважаю её торг."};
            case 200 -> new String[]{"Торгую честно: зелья и свитки телепорта.", "Свиток на площадь и свиток к выходу", "города — по 40 монет у прилавка."};
            case 201 -> new String[]{"Зелье лечения — 12 монет.", "Свиток на площадь (991, 178) и свиток", "к выходу за город (906, 241) — по 40.", "Звёзды заточки у меня не купишь:", "они падают с тварей и даются за квесты."};
            case 202 -> new String[]{"Скупаю руду, цветки, железо, эссенцию,", "жемчуг и свечи маяка — цены внизу.", "Лутай с тварей всё: на крафты пригодится."};
            case 300 -> new String[]{"Класс выбирается один раз и навсегда.", "Спрашивай про пути — решим вместе."};
            case 301 -> new String[]{"Мечник: физ. 4.5, крит 12%, вамп 4%.", "Маг: маг. 4.2, крит 10%, вамп 4%.", "Танк: физ. 6, крит 8%, вамп 6% + щит.", "Стартовый сет и +30 XP, +20 монет — всем."};
            case 302 -> new String[]{"Новичкам проще Мечником — прощает ошибки.", "Маг раскрывается с посохами Бездны,", "а Танк самый живучий, но медленнее бьёт."};
            case 400 -> new String[]{"Горячо? Заточка — моя стихия.", "Спрашивай про шансы или про звёзды."};
            case 401 -> new String[]{"Шанс: +1 — 85%, дальше падает до 12%.", "Провал обычной звездой ЛОМАЕТ предмет.", "Благословенная спасает вещь, но −1 уровень.", "Вещь +6 и выше — береги её."};
            case 402 -> new String[]{"Обычная звезда падает с тварей и квестов,", "благословенная — с элиток и боссов.", "На дорогих вещах она того стоит.", "Ярина звёзды не продаёт — и правильно."};
            case 500 -> new String[]{"Рецепты — моё ремесло, путник.", "Спрашивай про алхимию."};
            case 501 -> new String[]{"Рецепты открывают победы над боссами.", "В списке подсвечено то, что сварить можно", "прямо сейчас. Материалы спишутся из сумки."};
            case 600 -> new String[]{"Архив знает каждую тварь Лощин.", "Спрашивай про бестиарий и боссов."};
            case 601 -> new String[]{"Клавиша X — бестиарий Эйвары.", "Там видно, сколько тварей уже уложено:", "счётчик у каждой строки и итог видов.", "Бей разных — коллекция дороже."};
            case 602 -> new String[]{"Первый килл босса щедрее повторов,", "а каждая восьмая победа — дар судьбы.", "Компас на экране HUD ведёт к цели."};
            case 701 -> new String[]{"Город держится на площади: Ульрик, Ярина,", "Олаф, Дурин, Ремиус и Таль — все рядом.", "Мой дом — вот этот, у площади.", "Тихая гавань, да твари за воротами", "не дают скучать."};
            case 702 -> new String[]{"За городом бродят пачки: белые имена —", "обычные твари, красные — элитки.", "Вдали стерегут боссы воды и границы.", "В бестиарии (клавиша X) — кто чем богат."};
            case 703 -> new String[]{"Раз в час, если ты в городе, — набег:", "тридцать тварей кольцом жмут к площади.", "Продержись минуту. А Кровавая луна —", "редкая ночь: твари сильнее, награды вдвое."};
            case 704 -> new String[]{"Бери класс у Олафа, точи у Дурина,", "звёзды и свитки — у Ярины.", "Свиток на площадь сэкономит ноги,", "свиток к выходу — обратную дорогу.", "А дело дня — у меня, каждый день."};
            default -> new String[]{"..."};
        };
    }

    private String dialogueTitle(int node) {
        return switch (node) {
            case 100, 101, 102, 103 -> "Старейшина Ульрик";
            case 200, 201, 202 -> "Торговка Ярина";
            case 300, 301, 302 -> "Наставник Олаф";
            case 400, 401, 402 -> "Кузнец Дурин";
            case 500, 501 -> "Алхимик Ремиус";
            case 600, 601, 602 -> "Архивариус Таль";
            default -> npcName();
        };
    }

    // ---------- дейлик (зеркало NpcManager) ----------

    private String dailyName(int id) {
        return switch (id) {
            case 1 -> "Убей 12 обычных тварей";
            case 2 -> "Собери 8 Цветков залива";
            case 3 -> "Убей 2 элитки";
            case 4 -> "Повергни любого босса";
            default -> "—";
        };
    }

    private String dailyReward(int id) {
        return switch (id) {
            case 1 -> "+45 XP, +35 монет, Звезда заточки";
            case 2 -> "+40 XP, +45 монет";
            case 3 -> "+70 XP, +60 монет, Звезда заточки ×2";
            case 4 -> "+120 XP, +150 монет, Благословенная звезда";
            default -> "";
        };
    }

    private boolean dailyComplete() {
        int daily = sc("e2_daily");
        int prog = sc("e2_dprog");
        return switch (daily) {
            case 1 -> prog >= 12;
            case 2 -> countItem("bay_flower") >= 8;
            case 3 -> prog >= 2;
            case 4 -> prog >= 1;
            default -> false;
        };
    }

    private String dailyProgress() {
        int daily = sc("e2_daily");
        int prog = sc("e2_dprog");
        return switch (daily) {
            case 1 -> Math.min(prog, 12) + "/12";
            case 2 -> countItem("bay_flower") + "/8";
            case 3 -> Math.min(prog, 2) + "/2";
            case 4 -> Math.min(prog, 1) + "/1";
            default -> "0/0";
        };
    }

    // ---------- состояние ----------

    private String stateKey() {
        return role + "|" + sc("e2_dlgnode") + "|" + sc("e2_page") + "|" + sc("e2_archsel")
                + "|" + sc("e2_qstage") + "|" + sc("e2_qprog") + "|" + sc("e2_qneed") + "|" + sc("e2_intro")
                + "|" + sc("e2_money") + "|" + sc("e2_cls") + "|" + sc("e2_recipes")
                + "|" + sc("e2_daily") + "|" + sc("e2_dprog") + "|" + countItem("bay_flower") + "|" + countItem("shard");
    }

    private void addSlotButton(int x, int y, int w, String label, int slot) {
        btns.add(new Btn(x, y, w, 20, label, "slot" + slot));
    }

    private void addCloseButton(int x, int y, int w) {
        btns.add(new Btn(x, y, w, 20, "Закрыть (Esc)", null));
    }

    /** Тело страницы (строки) — считается каждый кадр из скоров. */
    private List<String> bodyLines() {
        int node = sc("e2_dlgnode");
        List<String> out = new ArrayList<>();
        if (node == 710) {
            int daily = sc("e2_daily");
            if (daily == 9) {
                out.add("Сегодняшнее дело уже сдано, путник.");
                out.add("Новое придёт завтра утром.");
            } else if (daily == 0) {
                out.add("Новое утро — новое дело. Выбери одно из трёх ниже.");
            } else {
                out.add(dailyName(daily));
                out.add("Прогресс: " + dailyProgress() + (dailyComplete() ? " — можно сдавать!" : ""));
                out.add("Награда: " + dailyReward(daily));
                if (daily == 2) out.add("Цветки сдаются все сразу — принеси 8.");
            }
            return out;
        }
        if (node > 0) {
            out.addAll(List.of(dialogueLines(node)));
            return out;
        }
        switch (role) {
            case "elder" -> {
                int stage = sc("e2_qstage");
                int prog = sc("e2_qprog"), need = sc("e2_qneed");
                switch (stage) {
                    case 0 -> out.add(sc("e2_intro") < 3
                            ? "Сначала — к Младе: сказительница в доме у площади (1005, 168) расскажет о мире."
                            : "Задание на площади: «Первые мобы» — убей 10 любых тварей за городом (белые имена).");
                    case 2 -> out.add("Задание: «Руки из озера» — собери 8 Цветков залива (красные маки у города и по берегу).");
                    case 21 -> {
                        int f = countItem("bay_flower");
                        out.add("Цветков залива в сумке: " + f + "/8.");
                        out.add(f >= 8 ? "Можно сдавать!" : "Красные маки — у города и по берегу.");
                    }
                    case 7 -> {
                        int sh = countItem("shard");
                        out.add("Осколков врат в сумке: " + sh + "/3.");
                        out.add(sh >= 3 ? "Врата можно открыть!" : "Осколки падают с боссов. Арена Архаэля — (902, 304).");
                    }
                    case 8 -> out.add("Задание: «Новая граница» — убей 15 обычных тварей границы (белые имена).");
                    case 12 -> out.add("Все задания выполнены! Сердце Бездны ждёт на дальнем юго-востоке (1340, -300).");
                    default -> {
                        boolean ready = need > 0 && prog >= need;
                        out.add(ready ? "Цель выполнена — задание можно сдать." : "Цель: " + Math.min(prog, Math.max(need, 0)) + "/" + need + ". Всё по заданию сверху экрана.");
                    }
                }
            }
            case "merchant" -> out.add("Покупка — верхние строки, продажа — нижние. Монет: " + sc("e2_money") + ". Клик по строке — сделка.");
            case "trainer" -> {
                int cls = sc("e2_cls");
                if (cls >= 1 && cls <= 3) {
                    out.add("Класс уже выбран: " + new String[]{"", "Мечник", "Маг", "Танк"}[cls] + ". Сменить его нельзя.");
                } else {
                    out.add("Выбери путь один раз и навсегда — стартовый сет и +30 XP, +20 монет в подарок.");
                }
            }
            case "smith" -> {
                out.add("Заточка: звезда в главной руке, вещь — в левой, клик ЛКМ в воздух.");
                out.add("Шанс падает с уровнем: +1 — 85% … +10 — 12%.");
                out.add("Провал обычной звездой ЛОМАЕТ предмет.");
                out.add("Благословенная звезда спасает вещь, но снимает 1 уровень.");
                out.add("Звёзды падают с тварей и даются за квесты.");
            }
            case "crafter" -> {
                int total = Math.max(1, (RecipeData.RECIPES.length + CRAFT_PER_PAGE - 1) / CRAFT_PER_PAGE);
                out.add("Крафты алхимика — страница " + (Math.min(sc("e2_page"), total - 1) + 1) + "/" + total + ". Клик по подсвеченному рецепту — создать.");
            }
            case "archivist" -> {
                int sel = sc("e2_archsel");
                if (sel <= 0) {
                    out.add("Архив Лощин: " + ArchivistData.ENTRIES.length + " записей. Клик по строке — подробности.");
                } else {
                    ArchivistData.Entry e = ArchivistData.ENTRIES[Math.min(sel - 1, ArchivistData.ENTRIES.length - 1)];
                    out.add(e.kind() + " • Уровень " + e.lvl());
                    out.add("Здоровье: " + e.hp() + (e.pd() > 0 ? " • Физ. урон: " + e.pd() : "") + (e.md() > 0 ? " • Маг. урон: " + e.md() : ""));
                    out.add("Броня: " + e.arm() + (e.marm() > 0 ? " • Маг. броня: " + e.marm() : ""));
                    out.add("Опыт: " + e.xp() + " • Монеты: " + e.money() + " • Скорость: " + e.spd());
                    if (e.drops().length > 0) out.add("Дроп:");
                }
            }
            case "lorekeeper" -> {
                if (sc("e2_intro") < 3) {
                    int page = Math.max(0, Math.min(2, sc("e2_page")));
                    out.addAll(List.of(LORE_PAGES[page]));
                } else {
                    out.add("Сказка рассказана. Чаю?");
                    int daily = sc("e2_daily");
                    if (daily == 9) out.add("Дело дня на сегодня уже сдано.");
                    else if (daily >= 1 && daily <= 4) out.add("Дело дня: " + dailyName(daily) + " (" + dailyProgress() + ").");
                    else out.add("Новое дело дня ждёт тебя ниже.");
                }
            }
            default -> out.add("...");
        }
        return out;
    }

    private String elderMainLabel() {
        int stage = sc("e2_qstage");
        int prog = sc("e2_qprog"), need = sc("e2_qneed");
        return switch (stage) {
            case 0 -> sc("e2_intro") < 3 ? "Сначала — к Младе" : "Взять квест: Первые мобы";
            case 2 -> "Взять квест: Руки из озера";
            case 21 -> countItem("bay_flower") >= 8 ? "Сдать: 8 Цветков залива" : "Цветков залива: " + countItem("bay_flower") + "/8";
            case 7 -> countItem("shard") >= 3 ? "Открыть врата (3 осколка)" : "Врата: осколков " + countItem("shard") + "/3";
            case 8 -> "Взять квест: Новая граница";
            case 12 -> "Все задания выполнены!";
            default -> (need > 0 && prog >= need) ? "Сдать квест" : "Квест активен: " + Math.min(prog, Math.max(need, 0)) + "/" + need;
        };
    }

    private boolean isListRole() {
        int node = sc("e2_dlgnode");
        if (node > 0) return false;
        return switch (role) {
            case "merchant", "crafter" -> true;
            case "archivist" -> sc("e2_archsel") <= 0;
            default -> false;
        };
    }

    /** Кнопки страницы — пересборка при смене состояния. */
    private void rebuildButtons() {
        btns.clear();
        int x = px() + 12;
        int w = PANEL_W - 24;
        int node = sc("e2_dlgnode");
        int closeY = py() + PANEL_H - 30;
        if (node == 710) {
            int daily = sc("e2_daily");
            int by = py() + 36 + bodyLines().size() * 11 + 10;
            if (daily == 0) {
                long day = 0;
                try { day = MinecraftClient.getInstance().world.getTime() / 24000L; } catch (Throwable ignored) { }
                int base = (int) (((day % 4) + 4) % 4);
                int[] off = {base + 1, (base + 1) % 4 + 1, (base + 2) % 4 + 1};
                int[] slots = {19, 21, 23};
                for (int i = 0; i < 3; i++) {
                    addSlotButton(x, by, w, dailyName(off[i]) + "  •  " + dailyReward(off[i]), slots[i]);
                    by += 24;
                }
            } else if (daily >= 1 && daily <= 4) {
                if (dailyComplete()) {
                    addSlotButton(x, by, w, "Забрать награду: " + dailyReward(daily), 22);
                    by += 24;
                } else {
                    addSlotButton(x, by, w, "Отказаться от дела", 21);
                    by += 24;
                    addSlotButton(x, by, w, "Напомнить цель", 23);
                    by += 24;
                }
            }
            addSlotButton(x, by, w, "◀ Назад к разговору", 0);
            addCloseButton(x + w - 130, closeY, 130);
            return;
        }
        if (node > 0) {
            int by = py() + 36 + bodyLines().size() * 11 + 10;
            switch (node) {
                case 100 -> {
                    addSlotButton(x, by, w, "О городе", 19); by += 24;
                    addSlotButton(x, by, w, "О глубине", 20); by += 24;
                    addSlotButton(x, by, w, "О деле Млады", 21); by += 24;
                }
                case 200 -> {
                    addSlotButton(x, by, w, "Про товар", 19); by += 24;
                    addSlotButton(x, by, w, "Про скупку", 20); by += 24;
                }
                case 300 -> {
                    addSlotButton(x, by, w, "Три пути", 19); by += 24;
                    addSlotButton(x, by, w, "Совет новичку", 20); by += 24;
                }
                case 400 -> {
                    addSlotButton(x, by, w, "Шансы и риск", 19); by += 24;
                    addSlotButton(x, by, w, "Про звёзды", 20); by += 24;
                }
                case 500 -> { addSlotButton(x, by, w, "Про алхимию", 19); by += 24; }
                case 600 -> {
                    addSlotButton(x, by, w, "Бестиарий (X)", 19); by += 24;
                    addSlotButton(x, by, w, "О боссах", 20); by += 24;
                }
                default -> { }
            }
            boolean sub = node >= 101 && node <= 704 && !(node == 100 || node == 200 || node == 300 || node == 400 || node == 500 || node == 600);
            if (sub) {
                addSlotButton(x, by, w, "◀ Назад", 0);
                by += 24;
            }
            addCloseButton(x + w - 130, closeY, 130);
            return;
        }
        switch (role) {
            case "elder" -> {
                int by = py() + 36 + bodyLines().size() * 11 + 10;
                addSlotButton(x, by, w, elderMainLabel(), 4); by += 24;
                addSlotButton(x, by, w, "Поговорить с Ульриком", 22);
            }
            case "merchant" -> addSlotButton(x, closeY, 150, "Поговорить", 8);
            case "trainer" -> {
                int by = py() + 36 + bodyLines().size() * 11 + 10;
                if (sc("e2_cls") == 0) {
                    addSlotButton(x, by, w, "Мечник — физ. 4.5, крит 12%, вамп 4%", 11); by += 24;
                    addSlotButton(x, by, w, "Маг — маг. 4.2, крит 10%, вамп 4%", 13); by += 24;
                    addSlotButton(x, by, w, "Танк — физ. 6, крит 8%, вамп 6% + щит", 15); by += 24;
                }
                addSlotButton(x, by, w, "Поговорить с Олафом", 22);
            }
            case "smith" -> {
                int by = py() + 36 + bodyLines().size() * 11 + 10;
                addSlotButton(x, by, w, "Поговорить с Дурином", 22);
            }
            case "crafter" -> {
                addSlotButton(x, closeY, 150, "Поговорить", 4);
                int total = Math.max(1, (RecipeData.RECIPES.length + CRAFT_PER_PAGE - 1) / CRAFT_PER_PAGE);
                int page = Math.max(0, Math.min(sc("e2_page"), total - 1));
                if (page > 0) addSlotButton(x + 160, closeY, 110, "◀ Назад", 0);
                if (page < total - 1) addSlotButton(x + 280, closeY, 110, "Вперёд ▶", 8);
            }
            case "archivist" -> {
                if (sc("e2_archsel") > 0) {
                    int by = py() + 36 + bodyLines().size() * 11 + 10;
                    addSlotButton(x, by, w, "◀ К списку", 0);
                } else {
                    addSlotButton(x, closeY, 150, "Поговорить", 4);
                    int archPages = Math.max(1, (ArchivistData.ENTRIES.length + ARCH_PER_PAGE - 1) / ARCH_PER_PAGE);
                    int page = Math.max(0, Math.min(sc("e2_page"), archPages - 1));
                    if (page > 0) addSlotButton(x + 160, closeY, 110, "◀ Назад", 0);
                    if ((page + 1) * ARCH_PER_PAGE < ArchivistData.ENTRIES.length) addSlotButton(x + 280, closeY, 110, "Вперёд ▶", 8);
                }
            }
            case "lorekeeper" -> {
                if (sc("e2_intro") < 3) {
                    int page = Math.max(0, Math.min(2, sc("e2_page")));
                    int by = py() + 36 + bodyLines().size() * 11 + 10;
                    if (page > 0) { addSlotButton(x, by, w, "◀ Назад", 20); by += 24; }
                    addSlotButton(x, by, w, page < 2 ? "Далее ▶" : "Понятно! К Ульрику (+15 XP, +10 монет)", 26);
                } else {
                    int by = py() + 36 + bodyLines().size() * 11 + 10;
                    addSlotButton(x, by, w, "Ежедневные дела", 19); by += 24;
                    addSlotButton(x, by, w, "О городе и людях", 20); by += 24;
                    addSlotButton(x, by, w, "О тварях и боссах", 21); by += 24;
                    addSlotButton(x, by, w, "О набегах и Кровавой луне", 22); by += 24;
                    addSlotButton(x, by, w, "Советы путнику", 23);
                }
            }
            default -> { }
        }
        addCloseButton(x + w - 130, closeY, 130);
    }

    /** Строки-списки (лавка/крафты/архив) — рисование и зоны клика. */
    private void drawRows(DrawContext ctx, int mouseX, int mouseY) {
        rows.clear();
        if (isListRole() == false && !(role.equals("archivist") && sc("e2_dlgnode") == 0)) return;
        int x = px() + 12;
        int w = PANEL_W - 24;
        int y = py() + 36 + bodyLines().size() * 11 + 8;
        switch (role) {
            case "merchant" -> {
                if (sc("e2_dlgnode") > 0) return;
                ctx.drawText(this.textRenderer, "Купить:", x, y, 0xFFFFD75F, false);
                y += 12;
                for (int i = 0; i < BUY_IID.length; i++) {
                    rowHover(ctx, x, y, w, 18, mouseX, mouseY);
                    drawIcon(ctx, BUY_IID[i], x + 2, y);
                    String label = itemName(BUY_IID[i]);
                    ctx.drawText(this.textRenderer, label, x + 22, y + 4, 0xFFE8E8E8, false);
                    String price = BUY_PRICE[i] + " монет";
                    ctx.drawText(this.textRenderer, price, x + w - this.textRenderer.getWidth(price), y + 4, 0xFFFFD75F, false);
                    rows.add(new Row(x, y, w, 18, "slot" + BUY_SLOT[i]));
                    y += 19;
                }
                y += 4;
                ctx.drawText(this.textRenderer, "Продать всё:", x, y, 0xFFFFD75F, false);
                y += 12;
                for (int i = 0; i < SELL_IID.length; i++) {
                    int cnt = countItem(SELL_IID[i]);
                    rowHover(ctx, x, y, w, 18, mouseX, mouseY);
                    drawIcon(ctx, SELL_IID[i], x + 2, y);
                    String label = itemName(SELL_IID[i]) + " ×" + cnt;
                    ctx.drawText(this.textRenderer, label, x + 22, y + 4, cnt > 0 ? 0xFFE8E8E8 : 0xFF8A8F9A, false);
                    String price = "+" + cnt * SELL_PRICE[i] + " монет";
                    ctx.drawText(this.textRenderer, price, x + w - this.textRenderer.getWidth(price), y + 4, 0xFFFFD75F, false);
                    rows.add(new Row(x, y, w, 18, "slot" + (18 + i)));
                    y += 19;
                }
            }
            case "crafter" -> {
                if (sc("e2_dlgnode") > 0) return;
                int total = Math.max(1, (RecipeData.RECIPES.length + CRAFT_PER_PAGE - 1) / CRAFT_PER_PAGE);
                int page = Math.max(0, Math.min(sc("e2_page"), total - 1));
                int recipes = sc("e2_recipes");
                for (int i = 0; i < CRAFT_PER_PAGE; i++) {
                    int idx = page * CRAFT_PER_PAGE + i;
                    if (idx >= RecipeData.RECIPES.length) break;
                    rowHover(ctx, x, y, w, 15, mouseX, mouseY);
                    RecipeData.Recipe r = RecipeData.RECIPES[idx];
                    boolean unlocked = r.bit() < 0 || ((recipes >>> r.bit()) & 1) == 1;
                    String label;
                    if (unlocked) {
                        drawIcon(ctx, r.out(), x + 2, y);
                        StringBuilder mats = new StringBuilder();
                        for (int m = 0; m < r.mats().length; m++) {
                            if (m > 0) mats.append(", ");
                            mats.append(itemName(r.mats()[m])).append(" ×").append(r.counts()[m]);
                        }
                        label = itemName(r.out()) + (r.cnt() > 1 ? " ×" + r.cnt() : "") + " — " + mats;
                        ctx.drawText(this.textRenderer, this.textRenderer.trimToWidth(label, w - 24), x + 22, y + 3, 0xFFE8E8E8, false);
                    } else {
                        drawIcon(ctx, "minecraft:book", x + 2, y);
                        label = itemName(r.out()) + " — рецепт не изучен";
                        ctx.drawText(this.textRenderer, this.textRenderer.trimToWidth(label, w - 24), x + 22, y + 3, 0xFF8A8F9A, false);
                    }
                    rows.add(new Row(x, y, w, 15, "slot" + CRAFT_SLOTS[i]));
                    y += 15;
                }
            }
            case "archivist" -> {
                if (sc("e2_dlgnode") > 0) return;
                int sel = sc("e2_archsel");
                if (sel <= 0) {
                    int archPages = Math.max(1, (ArchivistData.ENTRIES.length + ARCH_PER_PAGE - 1) / ARCH_PER_PAGE);
                    int page = Math.max(0, Math.min(sc("e2_page"), archPages - 1));
                    for (int i = 0; i < ARCH_PER_PAGE; i++) {
                        int idx = page * ARCH_PER_PAGE + i;
                        if (idx >= ArchivistData.ENTRIES.length) break;
                        rowHover(ctx, x, y, w, 13, mouseX, mouseY);
                        ArchivistData.Entry e = ArchivistData.ENTRIES[idx];
                        drawIcon(ctx, e.icon(), x + 2, y);
                        int col = e.kind().contains("Босс") ? 0xFFFF5555 : e.kind().contains("Элит") ? 0xFFFF8888 : 0xFFE8E8E8;
                        String label = e.name() + " — ур. " + e.lvl() + " • " + e.kind();
                        ctx.drawText(this.textRenderer, this.textRenderer.trimToWidth(label, w - 24), x + 22, y + 3, col, false);
                        rows.add(new Row(x, y, w, 13, "slot" + (9 + i)));
                        y += 13;
                    }
                } else {
                    ArchivistData.Entry e = ArchivistData.ENTRIES[Math.min(sel - 1, ArchivistData.ENTRIES.length - 1)];
                    for (int i = 0; i < e.drops().length && i < 10; i++) { // v96: чтобы не залезать на кнопки внизу
                        ArchivistData.Drop dr = e.drops()[i];
                        drawIcon(ctx, dr.mat(), x + 2, y);
                        String label = dr.name() + " — " + dr.chancePct() + "%";
                        ctx.drawText(this.textRenderer, this.textRenderer.trimToWidth(label, w - 24), x + 22, y + 3, 0xFFE8E8E8, false);
                        rows.add(new Row(x, y, w, 13, null));
                        y += 13;
                    }
                }
            }
            default -> { }
        }
    }

    /** Подсветка строки списка под курсором (как выбранный квест в журнале). */
    private void rowHover(DrawContext ctx, int x, int y, int w, int h, int mouseX, int mouseY) {
        if (mouseX >= x && mouseX < x + w && mouseY >= y && mouseY < y + h) {
            ctx.fill(x, y, x + w, y + h, 0xFF232B3D);
            ctx.fill(x, y + 1, x + 3, y + h - 1, 0xFFFFD75E);
        }
    }

    /** v88: кнопки в стиле журнального HUD — тёмные плашки, золотой акцент и рамка при наведении, стрелка справа. */
    private void drawBtns(DrawContext ctx, int mouseX, int mouseY) {
        for (Btn b : btns) {
            boolean hov = mouseX >= b.x && mouseX < b.x + b.w && mouseY >= b.y && mouseY < b.y + b.h;
            ctx.fill(b.x, b.y, b.x + b.w, b.y + b.h, hov ? 0xFF28324A : 0xFF1B2130);
            ctx.drawBorder(b.x, b.y, b.w, b.h, hov ? 0xFF8A6D2F : 0xFF46566B);
            if (hov) ctx.fill(b.x, b.y + 3, b.x + 3, b.y + b.h - 3, 0xFFFFD75E);
            String label = this.textRenderer.trimToWidth(b.label, b.w - 24);
            int ty = b.y + (b.h - 9) / 2;
            ctx.drawText(this.textRenderer, label, b.x + 10, ty, hov ? 0xFFFFD75E : 0xFFE8E8E8, false);
            if (hov) {
                String arrow = "›";
                ctx.drawText(this.textRenderer, arrow, b.x + b.w - 10 - this.textRenderer.getWidth(arrow), ty, 0xFFFFD75E, false);
            }
        }
    }

    @Override
    protected void init() {
        super.init();
        rebuildButtons();
        lastKey = stateKey();
    }

    @Override
    public boolean mouseClicked(double mouseX, double mouseY, int button) {
        if (button == 0) {
            for (Btn b : btns) {
                if (mouseX >= b.x && mouseX < b.x + b.w && mouseY >= b.y && mouseY < b.y + b.h) {
                    if (b.action == null) this.close(); else send(b.action);
                    return true;
                }
            }
            for (Row r : rows) {
                if (mouseX >= r.x && mouseX < r.x + r.w && mouseY >= r.y && mouseY < r.y + r.h) {
                    if (r.action != null) send(r.action);
                    return true;
                }
            }
        }
        return super.mouseClicked(mouseX, mouseY, button);
    }

    @Override
    public void render(DrawContext context, int mouseX, int mouseY, float delta) {
        context.fill(0, 0, this.width, this.height, 0xFF0B0E13);
        String key = stateKey();
        if (!key.equals(lastKey)) {
            lastKey = key;
            rebuildButtons();
        }
        int x = px(), y = py();
        // v88: оформление в стиле журнального HUD (Cristalix quest-окно): тень, двойная рамка,
        // шапка с подзаголовком роли, золотая линия под шапкой. Геометрия тела/кнопок не меняется.
        context.fill(x + 3, y + 4, x + PANEL_W + 3, y + PANEL_H + 4, 0xA0000000);
        context.fill(x, y, x + PANEL_W, y + PANEL_H, 0xFF14161C);
        context.fill(x + 1, y + 1, x + PANEL_W - 1, y + 29, 0xFF1B212E);
        context.fill(x + 1, y + 1, x + PANEL_W - 1, y + 3, 0xFF8A6D2F);
        context.drawBorder(x, y, PANEL_W, PANEL_H, 0xFF8A6D2F);
        context.drawBorder(x + 2, y + 2, PANEL_W - 4, PANEL_H - 4, 0xFF2A3038);

        int node = sc("e2_dlgnode");
        String title = node == 710 ? "Сказительница Млада — дело дня" : node > 0 ? dialogueTitle(node) : npcName();
        context.drawText(this.textRenderer, title, x + 12, y + 10, npcColor().getColorValue() | 0xFF000000, false);
        String sub = roleSubtitle();
        int titleW = this.textRenderer.getWidth(title);
        if (!sub.isEmpty() && titleW + this.textRenderer.getWidth(sub) < PANEL_W - 150) {
            context.drawText(this.textRenderer, sub, x + 12 + titleW + 6, y + 10, 0xFF8A8F9A, false);
        }
        String hint = "Esc — закрыть";
        context.drawText(this.textRenderer, hint, x + PANEL_W - 12 - this.textRenderer.getWidth(hint), y + 10, 0xFF8A8F9A, false);
        context.fill(x + 12, y + 28, x + PANEL_W - 12, y + 29, 0xFF5A4A26);

        // тело
        int cy = y + 36;
        for (String line : bodyLines()) {
            if (cy > y + PANEL_H - 40) break;
            for (var ordered : this.textRenderer.wrapLines(Text.literal(line), PANEL_W - 24)) {
                if (cy > y + PANEL_H - 40) break;
                context.drawText(this.textRenderer, ordered, x + 12, cy, 0xFFD3DCE8, false);
                cy += 11;
            }
        }
        drawRows(context, mouseX, mouseY);
        drawBtns(context, mouseX, mouseY);
        super.render(context, mouseX, mouseY, delta);
    }
}
