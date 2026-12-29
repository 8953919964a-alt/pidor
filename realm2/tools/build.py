"""Procedural building kit for the realm2 settlements.

Every template is plain procedural geometry written into an .nbt structure
template (palette + blocks + entities).  Builders are deliberately simple but
layered: foundation, roads, houses with roofs, towers, walls with gates, lamps,
wells, trees, market stalls and arena rings.  Each region gets its own material
palette so the five regions read differently in game.

Marker entities (minecraft:marker with Tags) are embedded into the templates:
  r2_spawn   - a point where the AI spawner materialises mobs
  r2_board   - quest board (right next to an NPC/lectern)
  r2_arena   - boss arena anchor
  r2_shop    - merchant anchor
  r2_wp      - waypoint / fast travel anchor
"""
from __future__ import annotations

import math

AIR = None


class Builder:
    """Sparse block volume + entity list -> structure template dict."""

    def __init__(self, sx: int, sy: int, sz: int):
        self.sx, self.sy, self.sz = sx, sy, sz
        self.blocks: dict[tuple[int, int, int], tuple[str, dict | None]] = {}
        self.entities: list[dict] = []

    # -- primitives ---------------------------------------------------------
    def put(self, x: int, y: int, z: int, name, props: dict | None = None):
        if not (0 <= x < self.sx and 0 <= y < self.sy and 0 <= z < self.sz):
            return
        if name is AIR:
            self.blocks.pop((x, y, z), None)
        else:
            self.blocks[(x, y, z)] = (name, props)

    def box(self, x1, y1, z1, x2, y2, z2, name, props=None):
        for x in range(min(x1, x2), max(x1, x2) + 1):
            for y in range(min(y1, y2), max(y1, y2) + 1):
                for z in range(min(z1, z2), max(z1, z2) + 1):
                    self.put(x, y, z, name, props)

    def shell(self, x1, y1, z1, x2, y2, z2, name, props=None):
        """Hollow box (walls + floor + ceiling)."""
        for x in range(min(x1, x2), max(x1, x2) + 1):
            for y in range(min(y1, y2), max(y1, y2) + 1):
                for z in range(min(z1, z2), max(z1, z2) + 1):
                    edge = (
                        x in (x1, x2) or z in (z1, z2) or y in (y1, y2)
                    )
                    if edge:
                        self.put(x, y, z, name, props)

    def walls(self, x1, y1, z1, x2, y2, z2, name, props=None):
        """Vertical walls only (no floor/ceiling)."""
        for x in range(min(x1, x2), max(x1, x2) + 1):
            for z in range(min(z1, z2), max(z1, z2) + 1):
                if x in (x1, x2) or z in (z1, z2):
                    for y in range(min(y1, y2), max(y1, y2) + 1):
                        self.put(x, y, z, name, props)

    # -- decorative ---------------------------------------------------------
    def ground(self, y: int, top, filler, depth: int = 3):
        self.box(0, y - depth, 0, self.sx - 1, y - 1, self.sz - 1, filler)
        self.box(0, y, 0, self.sx - 1, y, self.sz - 1, top)

    def path(self, x1, z1, x2, z2, y: int, name="minecraft:dirt_path", width: int = 2):
        steps = max(abs(x2 - x1), abs(z2 - z1)) + 1
        for i in range(steps + 1):
            t = i / max(steps, 1)
            cx = round(x1 + (x2 - x1) * t)
            cz = round(z1 + (z2 - z1) * t)
            half = width // 2
            self.box(cx - half, y, cz - half, cx + half, y, cz + half, name)

    def lamp(self, x: int, y: int, z: int, post="minecraft:stripped_spruce_log",
             light="minecraft:lantern"):
        self.put(x, y, z, post)
        self.put(x, y + 1, z, post)
        self.put(x, y + 2, z, light, {"hanging": "false"})

    def tree(self, x: int, y: int, z: int, log="minecraft:oak_log",
             leaves="minecraft:oak_leaves", height: int = 4):
        for i in range(height):
            self.put(x, y + i, z, log, {"axis": "y"})
        top = y + height
        for dy, r in ((-1, 2), (0, 2), (1, 1), (2, 0)):
            for dx in range(-r, r + 1):
                for dz in range(-r, r + 1):
                    if abs(dx) == r and abs(dz) == r:
                        continue
                    self.put(x + dx, top + dy, z + dz, leaves,
                             {"persistent": "false"})

    def house(self, x: int, z: int, w: int, d: int, h: int, wall, roof,
              accent, window="minecraft:glass_pane", door_z=None):
        x2, z2 = x + w - 1, z + d - 1
        self.box(x, 0, z, x2, h - 1, z2, wall)          # solid core
        self.box(x + 1, 1, z + 1, x2 - 1, h - 2, z2 - 1, AIR)  # hollow
        self.box(x, h, z, x2, h, z2, accent)            # ceiling
        # pitched roof out of stair blocks
        for i in range(d // 2 + 1):
            zl, zr = z - 1 + i, z2 + 1 - i
            if zl > zr:
                break
            y = h + 1 + i
            self.box(x - 1, y, zl, x2 + 1, y, zl, roof, {"half": "bottom", "facing": "south"})
            self.box(x - 1, y, zr, x2 + 1, y, zr, roof, {"half": "bottom", "facing": "north"})
        for xx in (x + 1, x2 - 1):
            self.put(xx, 1, z2, window)
            self.put(xx, 2, z2, window)
            self.put(xx, 1, z, window)
        dz = z2 if door_z is None else door_z
        self.put(x + w // 2, 1, dz, "minecraft:oak_door",
                 {"half": "lower", "facing": "north"})
        self.put(x + w // 2, 2, dz, "minecraft:oak_door",
                 {"half": "upper", "facing": "north"})
        self.path(x + w // 2, dz, x + w // 2, min(dz + 4, self.sz - 1), 0)

    def tower(self, x: int, z: int, r: int, h: int, wall, roof, accent):
        for y in range(h):
            for dx in range(-r, r + 1):
                for dz in range(-r, r + 1):
                    if dx * dx + dz * dz > r * r + 1:
                        continue
                    edge = abs(dx) == r or abs(dz) == r or dx * dx + dz * dz > (r - 1) ** 2
                    if edge:
                        self.put(x + dx, y, z + dz, wall)
        for dx in range(-r - 1, r + 2):
            for dz in range(-r - 1, r + 2):
                if abs(dx) == r + 1 and abs(dz) == r + 1:
                    continue
                self.put(x + dx, h, z + dz, accent)
        for dx in range(-r, r + 1):
            for dz in range(-r, r + 1):
                if dx * dx + dz * dz <= r * r:
                    self.put(x + dx, h + 1, z + dz, roof)
        self.put(x, h + 2, z, "minecraft:lantern", {"hanging": "false"})
        for y in (2, 5, 8):
            if y < h:
                self.put(x, y, z, "minecraft:glass_pane")

    def wall_ring(self, x1: int, z1: int, x2: int, z2: int, y0: int, h: int, wall, cap):
        cx, cz = (x1 + x2) // 2, (z1 + z2) // 2
        gate = 3
        for x in range(x1, x2 + 1):
            for z in (z1, z2):
                if abs(x - cx) <= gate:
                    self.box(x, y0, z, x, y0 + 2, z, AIR)
                    self.put(x, y0 + 3, z, cap)
                    continue
                self.box(x, y0, z, x, y0 + h - 1, z, wall)
                self.put(x, y0 + h, z, cap)
        for z in range(z1, z2 + 1):
            for x in (x1, x2):
                if abs(z - cz) <= gate:
                    self.box(x, y0, z, x, y0 + 2, z, AIR)
                    self.put(x, y0 + 3, z, cap)
                    continue
                self.box(x, y0, z, x, y0 + h - 1, z, wall)
                self.put(x, y0 + h, z, cap)
        self.path(cx, z1, cx, z2, y0, "minecraft:gravel", 3)
        self.path(x1, cz, x2, cz, y0, "minecraft:gravel", 3)

    def well(self, x: int, z: int, rim, water="minecraft:water"):
        for dx in range(-2, 3):
            for dz in range(-2, 3):
                if max(abs(dx), abs(dz)) == 2:
                    self.put(x + dx, 1, z + dz, rim)
                else:
                    self.put(x + dx, 1, z + dz, water)
        for dx, dz in ((-2, -2), (2, -2), (-2, 2), (2, 2)):
            self.put(x + dx, 2, z + dz, rim)
            self.put(x + dx, 3, z + dz, rim)

    def stall(self, x: int, z: int, cloth, wood="minecraft:stripped_oak_log"):
        self.box(x, 1, z, x + 2, 1, z + 1, wood)
        for dx, dz in ((0, 0), (2, 0), (0, 1), (2, 1)):
            self.put(x + dx, 2, z + dz, "minecraft:barrel")
        self.box(x - 1, 3, z - 1, x + 3, 3, z + 2, cloth)

    # -- markers ------------------------------------------------------------
    def marker(self, x: int, y: int, z: int, tags: list[str], data: str | None = None):
        nbt = {"id": "minecraft:marker", "Tags": ["r2_poi"] + tags}
        if data:
            nbt["data"] = {"r2": data}
        self.entities.append({
            "pos": [x + 0.5, y + 0.5, z + 0.5],
            "blockPos": [x, y, z],
            "nbt": nbt,
        })

    def villager(self, x: int, y: int, z: int, tags: list[str], name: str | None = None):
        nbt = {
            "id": "minecraft:villager",
            "Tags": ["r2_npc"] + tags,
            "PersistenceRequired": 1,
            "Invulnerable": 1,
            "NoAI": 0,
            "Silent": 0,
        }
        if name:
            nbt["CustomName"] = name
            nbt["CustomNameVisible"] = 1
        self.entities.append({
            "pos": [x + 0.5, y + 0.5, z + 0.5],
            "blockPos": [x, y, z],
            "nbt": nbt,
        })

    # -- export -------------------------------------------------------------
    def to_template(self, data_version: int = 4189) -> dict:
        palette: list[dict] = []
        index: dict[tuple, int] = {}
        blocks = []
        for pos, (name, props) in sorted(self.blocks.items()):
            key = (name, tuple(sorted((props or {}).items())))
            idx = index.get(key)
            if idx is None:
                idx = len(palette)
                index[key] = idx
                entry = {"Name": name}
                if props:
                    entry["Properties"] = {k: str(v) for k, v in props.items()}
                palette.append(entry)
            blocks.append({"pos": list(pos), "state": idx})
        return {
            "DataVersion": data_version,
            "size": [self.sx, self.sy, self.sz],
            "palette": {"palette": palette},
            "blocks": blocks,
            "entities": self.entities,
        }


# --------------------------------------------------------------------------
# region palettes: (wall, roof, accent, path, wood, cloth, glowstone)
PALETTES = {
    1: {  # Пепельные Пустоши
        "wall": "minecraft:tuff_bricks", "roof": "minecraft:tuff_brick_stairs",
        "accent": "minecraft:polished_blackstone_bricks", "path": "minecraft:dirt_path",
        "wood": "minecraft:stripped_dark_oak_log", "cloth": "minecraft:orange_wool",
        "light": "minecraft:lantern", "tree_log": "minecraft:dead_bush",
        "tree_leaf": "minecraft:dead_bush", "sky": "ash",
    },
    2: {  # Сумеречный Лес
        "wall": "minecraft:oak_planks", "roof": "minecraft:dark_oak_stairs",
        "accent": "minecraft:cobblestone", "path": "minecraft:gravel",
        "wood": "minecraft:stripped_oak_log", "cloth": "minecraft:green_wool",
        "light": "minecraft:lantern", "tree_log": "minecraft:dark_oak_log",
        "tree_leaf": "minecraft:dark_oak_leaves", "sky": "dusk",
    },
    3: {  # Кристальные Пики
        "wall": "minecraft:stone_bricks", "roof": "minecraft:stone_brick_stairs",
        "accent": "minecraft:quartz_block", "path": "minecraft:calcite",
        "wood": "minecraft:stripped_birch_log", "cloth": "minecraft:light_blue_wool",
        "light": "minecraft:end_rod", "tree_log": "minecraft:birch_log",
        "tree_leaf": "minecraft:birch_leaves", "sky": "crystal",
    },
    4: {  # Затонувшие Чертоги
        "wall": "minecraft:prismarine_bricks", "roof": "minecraft:dark_prismarine_stairs",
        "accent": "minecraft:dark_prismarine", "path": "minecraft:prismarine",
        "wood": "minecraft:stripped_spruce_log", "cloth": "minecraft:cyan_wool",
        "light": "minecraft:sea_lantern", "tree_log": "minecraft:brown_mushroom_block",
        "tree_leaf": "minecraft:sea_pickle", "sky": "deep",
    },
    5: {  # Бездна Эйвара
        "wall": "minecraft:polished_blackstone_bricks", "roof": "minecraft:blackstone_stairs",
        "accent": "minecraft:gilded_blackstone", "path": "minecraft:blackstone",
        "wood": "minecraft:stripped_crimson_stem", "cloth": "minecraft:purple_wool",
        "light": "minecraft:soul_lantern", "tree_log": "minecraft:crimson_stem",
        "tree_leaf": "minecraft:shroomlight", "sky": "abyss",
    },
}


def _decorate(b: Builder, pal: dict, rng, count: int, y: int = 1):
    """Scatter lamps/trees inside the plot, avoiding the middle road."""
    for _ in range(count):
        x = rng.randrange(2, b.sx - 2)
        z = rng.randrange(2, b.sz - 2)
        if rng.random() < 0.45:
            b.lamp(x, y, z, pal["wood"], pal["light"])
        else:
            b.tree(x, y, z, pal["tree_log"], pal["tree_leaf"], rng.randrange(3, 6))


def village(rng, pal: dict) -> Builder:
    size = 26
    b = Builder(size, 24, size)
    b.ground(0, "minecraft:grass_block", "minecraft:dirt")
    b.path(4, 13, 21, 13, 0, pal["path"], 3)
    for hx, hz, w, d in ((4, 4, 7, 6), (14, 4, 7, 6), (4, 17, 7, 6), (14, 17, 7, 6)):
        b.house(hx, hz, w, d, 4, pal["wall"], pal["roof"], pal["accent"])
    b.well(13, 13, pal["accent"])
    b.stall(20, 15, pal["cloth"], pal["wood"])
    b.lamp(10, 1, 10, pal["wood"], pal["light"])
    b.lamp(17, 1, 16, pal["wood"], pal["light"])
    _decorate(b, pal, rng, 6)
    b.marker(13, 1, 11, ["r2_board"], "village")
    b.marker(6, 1, 10, ["r2_spawn", "r2_tier1"])
    b.marker(19, 1, 8, ["r2_spawn", "r2_tier1"])
    b.villager(12, 1, 12, ["r2_elder"], '{"text":"Староста","color":"yellow"}')
    b.marker(13, 1, 16, ["r2_wp"], "village")
    return b


def town(rng, pal: dict) -> Builder:
    size = 36
    b = Builder(size, 28, size)
    b.ground(0, "minecraft:grass_block", "minecraft:dirt")
    b.wall_ring(1, 1, size - 2, size - 2, 1, 4, pal["wall"], pal["accent"])
    b.path(18, 2, 18, 33, 0, pal["path"], 4)
    b.path(2, 18, 33, 18, 0, pal["path"], 4)
    spots = [(4, 4), (24, 4), (4, 24), (24, 24), (11, 5), (26, 11), (5, 26), (20, 26)]
    for hx, hz in spots:
        b.house(hx, hz, 8, 7, rng.choice((4, 5)), pal["wall"], pal["roof"], pal["accent"])
    b.tower(18, 18, 3, 12, pal["wall"], pal["roof"], pal["accent"])
    b.well(13, 13, pal["accent"])
    b.stall(21, 14, pal["cloth"], pal["wood"])
    b.stall(13, 21, pal["cloth"], pal["wood"])
    _decorate(b, pal, rng, 8)
    b.marker(18, 1, 15, ["r2_board"], "town")
    b.marker(9, 1, 18, ["r2_spawn", "r2_tier2"])
    b.marker(27, 1, 18, ["r2_spawn", "r2_tier2"])
    b.villager(18, 1, 14, ["r2_mayor"], '{"text":"Бургомистр","color":"gold"}')
    b.marker(18, 1, 26, ["r2_shop"], "shop")
    b.marker(18, 1, 8, ["r2_wp"], "town")
    return b


def city(rng, pal: dict) -> Builder:
    size = 48
    b = Builder(size, 32, size)
    b.ground(0, "minecraft:stone_bricks", "minecraft:stone")
    b.ground(0, "minecraft:grass_block", "minecraft:dirt")
    b.wall_ring(1, 1, size - 2, size - 2, 1, 6, pal["wall"], pal["accent"])
    for t in ((4, 4), (size - 5, 4), (4, size - 5), (size - 5, size - 5)):
        b.tower(t[0], t[1], 3, 14, pal["wall"], pal["roof"], pal["accent"])
    b.path(24, 2, 24, 45, 0, pal["path"], 5)
    b.path(2, 24, 45, 24, 0, pal["path"], 5)
    for hx in (6, 33):
        for hz in (6, 16, 33, 38):
            b.house(hx, hz, 9, 7, rng.choice((4, 5, 6)), pal["wall"], pal["roof"], pal["accent"])
    for hz in (6, 33):
        for hx in (15, 27):
            b.house(hx, hz, 7, 8, 4, pal["wall"], pal["roof"], pal["accent"])
    b.tower(24, 24, 4, 18, pal["wall"], pal["roof"], pal["accent"])
    b.box(22, 1, 22, 26, 1, 26, pal["accent"])
    b.box(20, 1, 20, 28, 1, 28, pal["accent"])
    b.well(15, 15, pal["accent"])
    b.well(33, 15, pal["accent"])
    b.stall(18, 20, pal["cloth"], pal["wood"])
    b.stall(28, 20, pal["cloth"], pal["wood"])
    b.stall(18, 28, pal["cloth"], pal["wood"])
    b.stall(28, 28, pal["cloth"], pal["wood"])
    _decorate(b, pal, rng, 12)
    b.marker(24, 1, 20, ["r2_board"], "city")
    b.marker(10, 1, 24, ["r2_spawn", "r2_tier3"])
    b.marker(38, 1, 24, ["r2_spawn", "r2_tier3"])
    b.villager(24, 1, 19, ["r2_king"], '{"text":"Наместник","color":"gold"}')
    b.marker(24, 1, 34, ["r2_shop"], "shop")
    b.marker(24, 1, 10, ["r2_wp"], "city")
    return b


def capital(rng, pal: dict) -> Builder:
    size = 64
    b = Builder(size, 40, size)
    b.ground(0, "minecraft:grass_block", "minecraft:dirt")
    b.wall_ring(1, 1, size - 2, size - 2, 1, 8, pal["wall"], pal["accent"])
    for t in ((4, 4), (size - 5, 4), (4, size - 5), (size - 5, size - 5),
              (4, size // 2), (size - 5, size // 2), (size // 2, 4), (size // 2, size - 5)):
        b.tower(t[0], t[1], 3, 16, pal["wall"], pal["roof"], pal["accent"])
    b.path(32, 2, 32, 61, 0, pal["path"], 6)
    b.path(2, 32, 61, 32, 0, pal["path"], 6)
    # palace in the middle
    b.box(22, 1, 22, 42, 1, 42, pal["accent"])
    b.shell(24, 2, 24, 40, 12, 40, pal["wall"])
    b.box(25, 2, 25, 39, 11, 39, AIR)
    b.box(24, 2, 24, 40, 2, 40, pal["accent"])
    for x in range(24, 41):
        for z in range(24, 41):
            if x in (24, 40) or z in (24, 40):
                b.put(x, 13, z, pal["roof"], {"half": "bottom", "facing": "north"})
    b.put(32, 3, 24, "minecraft:oak_door", {"half": "lower", "facing": "north"})
    b.put(32, 4, 24, "minecraft:oak_door", {"half": "upper", "facing": "north"})
    for hx in (6, 48):
        for hz in (6, 18, 34, 46):
            b.house(hx, hz, 9, 8, rng.choice((5, 6)), pal["wall"], pal["roof"], pal["accent"])
    for hz in (6, 48):
        for hx in (18, 28, 38):
            b.house(hx, hz, 8, 9, 5, pal["wall"], pal["roof"], pal["accent"])
    for i in range(4):
        b.stall(14 + i * 10, 20, pal["cloth"], pal["wood"])
        b.stall(14 + i * 10, 44, pal["cloth"], pal["wood"])
    b.well(14, 32, pal["accent"])
    b.well(50, 32, pal["accent"])
    _decorate(b, pal, rng, 18)
    b.marker(32, 1, 26, ["r2_board"], "capital")
    b.marker(10, 1, 32, ["r2_spawn", "r2_tier4"])
    b.marker(54, 1, 32, ["r2_spawn", "r2_tier4"])
    b.marker(32, 1, 58, ["r2_spawn", "r2_tier4"])
    b.villager(32, 3, 26, ["r2_ruler"], '{"text":"Владыка Реалма","color":"light_purple"}')
    b.marker(32, 1, 50, ["r2_shop"], "shop")
    b.marker(32, 1, 6, ["r2_wp"], "capital")
    return b


def camp(rng, pal: dict) -> Builder:
    size = 18
    b = Builder(size, 16, size)
    b.ground(0, "minecraft:coarse_dirt", "minecraft:dirt")
    b.box(4, 1, 4, 8, 1, 8, pal["wood"])
    b.box(10, 1, 4, 14, 1, 8, pal["wood"])
    b.box(4, 1, 10, 8, 1, 14, pal["wood"])
    for x in range(3, 9):
        for z in range(3, 9):
            if x in (3, 8) or z in (3, 8):
                b.put(x, 2, z, pal["cloth"])
                b.put(x, 3, z, pal["cloth"])
    b.put(6, 4, 6, AIR)
    for x in range(4, 15, 2):
        b.put(x, 1, 15, "minecraft:barrel")
    b.lamp(2, 1, 2, pal["wood"], pal["light"])
    b.lamp(15, 1, 2, pal["wood"], pal["light"])
    b.marker(9, 1, 9, ["r2_spawn", "r2_tier2"])
    b.marker(9, 1, 13, ["r2_spawn", "r2_tier2"])
    b.marker(9, 1, 4, ["r2_board"], "camp")
    return b


def arena(rng, pal: dict) -> Builder:
    size = 46
    b = Builder(size, 26, size)
    b.ground(0, "minecraft:stone_bricks", "minecraft:stone")
    cx = cz = size // 2
    for r in (16, 15, 14):
        for a in range(0, 360, 3):
            x = cx + int(round(math.cos(math.radians(a)) * r))
            z = cz + int(round(math.sin(math.radians(a)) * r))
            for y in range(1, 4 if r == 14 else 3):
                b.put(x, y, z, pal["wall"])
            b.put(x, 4, z, pal["accent"])
    for a in range(0, 360, 45):
        x = cx + int(round(math.cos(math.radians(a)) * 18))
        z = cz + int(round(math.sin(math.radians(a)) * 18))
        b.box(x, 1, z, x, 6, z, pal["accent"])
        b.put(x, 7, z, pal["light"], {"hanging": "false"})
    b.box(cx - 4, 1, cz - 4, cx + 4, 1, cz + 4, pal["accent"])
    b.marker(cx, 1, cz, ["r2_arena"], "arena")
    b.marker(cx, 1, cz - 12, ["r2_spawn", "r2_tier4"])
    b.marker(cx, 1, cz + 12, ["r2_spawn", "r2_tier4"])
    return b


def ruins(rng, pal: dict) -> Builder:
    size = 22
    b = Builder(size, 18, size)
    b.ground(0, "minecraft:coarse_dirt", rng.choice(["minecraft:stone", "minecraft:gravel"]))
    for _ in range(9):
        x, z = rng.randrange(1, size - 6), rng.randrange(1, size - 6)
        h = rng.randrange(2, 7)
        b.box(x, 1, z, x + rng.randrange(1, 4), h, z + rng.randrange(1, 3), pal["wall"])
        if rng.random() < 0.6:
            b.put(x, h + 1, z, pal["accent"])
    for _ in range(4):
        x, z = rng.randrange(1, size - 2), rng.randrange(1, size - 2)
        b.box(x, 1, z, x + 1, 1, z + 1, pal["accent"])
    b.marker(11, 1, 11, ["r2_spawn", "r2_tier3"])
    b.marker(11, 1, 11, ["r2_board"], "ruins")
    b.marker(11, 2, 11, ["r2_shop"], "shop")
    return b


def shrine(rng, pal: dict) -> Builder:
    size = 12
    b = Builder(size, 16, size)
    b.ground(0, "minecraft:stone_bricks", "minecraft:stone")
    b.shell(3, 1, 3, 8, 6, 8, pal["wall"])
    b.box(4, 1, 4, 7, 5, 7, AIR)
    b.box(3, 7, 3, 8, 7, 8, pal["roof"], {"half": "bottom", "facing": "north"})
    b.put(5, 1, 8, "minecraft:oak_door", {"half": "lower", "facing": "south"})
    b.put(5, 2, 8, "minecraft:oak_door", {"half": "upper", "facing": "south"})
    for dx, dz in ((2, 2), (9, 2), (2, 9), (9, 9)):
        b.box(dx, 1, dz, dx, 4, dz, pal["accent"])
        b.put(dx, 5, dz, pal["light"], {"hanging": "false"})
    b.marker(5, 1, 6, ["r2_board"], "shrine")
    b.marker(5, 1, 4, ["r2_wp"], "shrine")
    b.marker(6, 2, 6, ["r2_shop"], "shop")
    return b


ARCHETYPES = {
    "village": village,
    "town": town,
    "city": city,
    "capital": capital,
    "camp": camp,
    "arena": arena,
    "ruins": ruins,
    "shrine": shrine,
}


def build_all(seed: int = 20261229):
    """Return {template_name: template_nbt} for every region."""
    import random

    out = {}
    for region, pal in PALETTES.items():
        for name, fn in ARCHETYPES.items():
            rng = random.Random(f"{seed}:{region}:{name}")
            b = fn(rng, pal)
            out[f"r{region}_{name}"] = b.to_template()
    return out
