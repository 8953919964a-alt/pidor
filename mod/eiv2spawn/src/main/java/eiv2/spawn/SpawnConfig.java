package eiv2.spawn;

import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import net.fabricmc.loader.api.FabricLoader;
import net.minecraft.server.MinecraftServer;

import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Конфиг точек спавна: config/eiv2spawn.json (создаётся из default_points.json в jar).
 * Одна точка = один моб с точкой появления, капом, таймером и триггером по дистанции,
 * как в датапачном spawner/pt_*.
 */
public class SpawnConfig {

    public static class Point {
        public String key = "";          // уникальный id точки, напр. "drowner_p0"
        public String mob = "minecraft:zombie";
        public int typeId = 0;           // e2_typeid для датапака (неймплейт/нейминг)
        public String name = "";
        public int lvl = 1;
        public double hp = 20;
        public double pd = 2;
        public int md = 0;
        public double arm = 0;
        public double spd = 0.25;
        public double scale = 1.0;
        public boolean elite = false;
        public String hand = "";         // напр. "minecraft:stone_sword"
        public String chest = "";
        public String helmet = "";       // "leather" | "iron" | ""
        public int x, y, z;
        public int cap = 2;
        public int trigger = 20;         // спавн при игроке <= trigger
        public int respawn = 30;         // секунд таймера при полном капе
        public int drop = 40;            // высота появления над точкой
        public int pack = 1;             // v79: сколько мобов спавнится пачкой за раз
        public double radius = 4;       // v79: разброс пачки вокруг точки
        public transient int timer = 0;  // рантайм, не сохраняется
    }

    public static class Root {
        public int version = 0;
        public List<Point> points = new ArrayList<>();
    }

    public static Root config = new Root();
    private static final Gson GSON = new GsonBuilder().setPrettyPrinting().create();

    public static void load(MinecraftServer server) {
        // сохраняем таймеры между перезагрузками конфига
        Map<String, Integer> timers = new HashMap<>();
        for (Point p : config.points) timers.put(p.key, p.timer);
        try {
            Path file = FabricLoader.getInstance().getConfigDir().resolve("eiv2spawn.json");
            if (!Files.exists(file)) {
                Files.createDirectories(file.getParent());
                try (InputStream in = SpawnConfig.class.getResourceAsStream("/eiv2spawn/default_points.json")) {
                    if (in != null) Files.copy(in, file);
                }
            }
            if (Files.exists(file)) {
                String text = Files.readString(file, StandardCharsets.UTF_8);
                Root parsed = GSON.fromJson(text, Root.class);
                if (parsed == null || parsed.version < 10) { // v10: баланс pd по тирам (белый<элитка<босс на уровне); v9: точки у города вынесены за город
                    // v8: Страж маяка — визер-скелет вместо ведьмы (ведьмы убраны из мобов полностью)
                    // v7: линейная цепочка от выхода из города — уровень пачек растёт с расстоянием, точки >=42 бл. друг от друга
                    // v6: +первые пачки от выхода из города (first_2/first_1/first_3 на западном маршруте)
                    try (InputStream in = SpawnConfig.class.getResourceAsStream("/eiv2spawn/default_points.json")) {
                        if (in != null) Files.copy(in, file, java.nio.file.StandardCopyOption.REPLACE_EXISTING);
                    }
                    text = Files.readString(file, StandardCharsets.UTF_8);
                    parsed = GSON.fromJson(text, Root.class);
                }
                config = parsed != null && parsed.points != null ? parsed : new Root();
            }
            for (Point p : config.points) {
                Integer t = timers.get(p.key);
                if (t != null) p.timer = t;
            }
            Eiv2Spawn.LOGGER.info("EIV2Spawn: loaded {} spawn points", config.points.size());
        } catch (Exception ex) {
            Eiv2Spawn.LOGGER.error("EIV2Spawn: failed to load config", ex);
            config = new Root();
        }
    }

    public static Point byKey(String key) {
        for (Point p : config.points) {
            if (p.key.equals(key)) return p;
        }
        return null;
    }
}
