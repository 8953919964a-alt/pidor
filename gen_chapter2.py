#!/usr/bin/env python3
"""
Глава 2 «Осколки Эйвара»: средневековый остров ~860x860 (как глава 1), без мобов.
Генерирует новые region-файлы мира (r.3..5) в /tmp/ch2region + превью /tmp/chapter2_preview.png.
Центр острова в мировых координатах: (2304, 2304). Уровень моря y=0.
"""
import math, random, struct, zlib, os, time, sys
from collections import defaultdict

SEED = 20261226
OX, OZ = 2304, 2304          # центр острова в мире
HALF = 560                   # половина стороны генерируемой области (локальные координаты)
SEA = 0
RNG = random.Random(SEED)

# ---------------------------------------------------------------- NBT codec
class Byte(int): pass
class Short(int): pass
class Int(int): pass
class Long(int): pass
class Float(float): pass
class Double(float): pass
class ByteArray(bytes): pass
class IntArray(list): pass
class LongArray(list): pass
class NbtList(list):
    def __init__(self, elem_type=0, items=()):
        super().__init__(items); self.elem_type = elem_type
class NbtCompound(dict): pass

def _wstr(out, s):
    b = s.encode("utf-8", "surrogatepass")
    return out + struct.pack(">H", len(b)) + b

def _tag_of(v):
    if isinstance(v, Byte): return 1
    if isinstance(v, Short): return 2
    if isinstance(v, Int): return 3
    if isinstance(v, Long): return 4
    if isinstance(v, Float): return 5
    if isinstance(v, Double): return 6
    if isinstance(v, ByteArray): return 7
    if isinstance(v, str): return 8
    if isinstance(v, NbtList): return 9
    if isinstance(v, NbtCompound): return 10
    if isinstance(v, IntArray): return 11
    if isinstance(v, LongArray): return 12
    raise TypeError(type(v))

def _wpayload(tag, v, out):
    if tag == 1: out += struct.pack(">b", int(v))
    elif tag == 2: out += struct.pack(">h", int(v))
    elif tag == 3: out += struct.pack(">i", int(v))
    elif tag == 4:
        x = int(v) & (2**64 - 1)
        out += struct.pack(">q", x - 2**64 if x >= 2**63 else x)
    elif tag == 5: out += struct.pack(">f", float(v))
    elif tag == 6: out += struct.pack(">d", float(v))
    elif tag == 7: out += struct.pack(">i", len(v)) + bytes(v)
    elif tag == 8: out = _wstr(out, v)
    elif tag == 9:
        out += struct.pack(">bi", v.elem_type, len(v))
        for it in v: out = _wpayload(v.elem_type, it, out)
    elif tag == 10:
        for k, val in v.items():
            t = _tag_of(val)
            out += struct.pack(">b", t); out = _wstr(out, k); out = _wpayload(t, val, out)
        out += b"\x00"
    elif tag == 11:
        out += struct.pack(">i", len(v)) + struct.pack(">%di" % len(v), *[int(x) for x in v])
    elif tag == 12:
        vals = []
        for x in v:
            x = int(x) & (2**64 - 1)
            vals.append(x - 2**64 if x >= 2**63 else x)
        out += struct.pack(">i", len(v)) + struct.pack(">%dq" % len(v), *vals)
    return out

def nbt_write(root):
    out = _wstr(struct.pack(">b", 10), "")
    return _wpayload(10, root, out)

# ---------------------------------------------------------------- noise
class NoiseGrid:
    def __init__(self, seed, cell):
        self.cell = float(cell)
        rng = random.Random(seed)
        self.x0 = int(math.floor((-HALF - 80) / cell))
        self.z0 = int(math.floor((-HALF - 80) / cell))
        nx = int(math.ceil((HALF + 80) / cell)) - self.x0 + 2
        nz = int(math.ceil((HALF + 80) / cell)) - self.z0 + 2
        self.g = [[rng.random() for _ in range(nz)] for _ in range(nx)]
        self.nx, self.nz = nx, nz
    def sample(self, x, z):
        gx = min(max(x / self.cell - self.x0, 0.0), self.nx - 1.001)
        gz = min(max(z / self.cell - self.z0, 0.0), self.nz - 1.001)
        ix = int(math.floor(gx)); iz = int(math.floor(gz))
        fx = gx - ix; fz = gz - iz
        sx = fx * fx * (3 - 2 * fx); sz = fz * fz * (3 - 2 * fz)
        g = self.g
        v00 = g[ix][iz]; v10 = g[ix+1][iz]; v01 = g[ix][iz+1]; v11 = g[ix+1][iz+1]
        return (v00 * (1-sx) + v10 * sx) * (1-sz) + (v01 * (1-sx) + v11 * sx) * sz

def fbm_factory(seed, cells):
    grids = [NoiseGrid(seed + i * 977, c) for i, c in enumerate(cells)]
    amps = [0.55 ** i for i in range(len(cells))]
    tot = sum(amps)
    def f(x, z):
        s = 0.0
        for g, a in zip(grids, amps): s += a * g.sample(x, z)
        return s / tot
    return f

fbm_hills = fbm_factory(SEED + 1, [300, 150, 75, 38])
fbm_coast = fbm_factory(SEED + 2, [420, 210, 105])
fbm_mtn = fbm_factory(SEED + 3, [160, 80, 40])
fbm_forest = fbm_factory(SEED + 4, [260, 130, 65])

def clamp(v, a, b): return a if v < a else b if v > b else v
def smooth01(t):
    t = clamp(t, 0.0, 1.0); return t * t * (3 - 2 * t)

def dist_seg(px, pz, ax, az, bx, bz):
    vx, vz = bx - ax, bz - az
    wx, wz = px - ax, pz - az
    L2 = vx * vx + vz * vz
    t = 0.0 if L2 == 0 else clamp((wx * vx + wz * vz) / L2, 0.0, 1.0)
    dx, dz = wx - t * vx, wz - t * vz
    return math.hypot(dx, dz)

def dist_poly(px, pz, pts):
    return min(dist_seg(px, pz, pts[i][0], pts[i][1], pts[i+1][0], pts[i+1][1]) for i in range(len(pts) - 1))

# ---------------------------------------------------------------- heightfield
N = 2 * HALF + 1
def idx(x, z): return (x + HALF) * N + (z + HALF)

PADS = [  # (x, z, flat_radius, height) ; height None = keep sampled
    (-190, 150, 60, 19.0),   # замок
    (30, 40, 95, 11.0),      # город
    (210, -190, 54, 10.0),   # деревня 1
    (-260, -120, 50, 12.0),  # деревня 2 (лесная)
    (252, -220, 16, 14.0),   # мельница
    (196, 196, 11, 2.0),     # руина у озера
]
LAKE = (250, 150)
RIVER = [(205, 155), (120, 185), (40, 225), (-30, 265), (-95, 330), (-140, 400), (-165, 470)]
MTN_A, MTN_B = (-370, -270), (-80, -365)

Hf = [0.0] * (N * N)
riverdist = [999.0] * (N * N)
t0 = time.time()
for gx in range(-HALF, HALF + 1):
    for gz in range(-HALF, HALF + 1):
        r = math.hypot(gx, gz)
        th = math.atan2(gz, gx)
        coastR = 430 + 90 * math.sin(3 * th + 1.3) + 45 * math.sin(7 * th + 2.1)
        edge = coastR - r + (fbm_coast(gx, gz) - 0.5) * 130
        t = smooth01((edge + 90) / 250.0)
        h = -6.0 + 19.0 * t
        h += (fbm_hills(gx, gz) - 0.5) * 17.0 * t
        dm = dist_seg(gx, gz, MTN_A[0], MTN_A[1], MTN_B[0], MTN_B[1])
        if dm < 190:
            h += 34.0 * math.exp(-((dm / 64.0) ** 2)) * (0.42 + 1.02 * fbm_mtn(gx, gz))
        for (px, pz, pr, ph) in PADS:
            if ph is None: continue
            d = math.hypot(gx - px, gz - pz)
            if d < pr + 45:
                f = 1.0 - smooth01((d - pr) / 45.0)
                h = h * (1 - f) + ph * f
        d = math.hypot(gx - LAKE[0], gz - LAKE[1])
        if d < 95:
            f = 1.0 - smooth01((d - 42) / 52.0)
            h = h * (1 - f) + (-2.0) * f
        Hf[idx(gx, gz)] = h
# river carve in bbox
rx0 = min(p[0] for p in RIVER) - 22; rx1 = max(p[0] for p in RIVER) + 22
rz0 = min(p[1] for p in RIVER) - 22; rz1 = max(p[1] for p in RIVER) + 22
for gx in range(max(rx0, -HALF), min(rx1, HALF) + 1):
    for gz in range(max(rz0, -HALF), min(rz1, HALF) + 1):
        d = dist_poly(gx, gz, RIVER)
        riverdist[idx(gx, gz)] = d
        if d < 18:
            f = smooth01((d - 4) / 11.0)
            target = -1.0
            j = idx(gx, gz)
            if Hf[j] > target:
                Hf[j] = Hf[j] * f + target * (1 - f)
H = [int(math.floor(h + 0.5)) for h in Hf]
print(f"heightfield done {time.time()-t0:.1f}s  hmin={min(H)} hmax={max(H)}", flush=True)

def h_at(x, z):
    x = clamp(x, -HALF, HALF); z = clamp(z, -HALF, HALF)
    return H[idx(int(x), int(z))]

def slope_at(x, z):
    h = h_at(x, z)
    return max(abs(h_at(x+1, z) - h), abs(h_at(x-1, z) - h), abs(h_at(x, z+1) - h), abs(h_at(x, z-1) - h))

def top_kind(x, z):
    h = h_at(x, z)
    if h < 0:
        if h >= -2: return ("minecraft:sand", "minecraft:sand")
        return ("minecraft:gravel", "minecraft:dirt") if fbm_hills(x*1.7, z*1.7) > 0.55 else ("minecraft:dirt", "minecraft:dirt")
    rd = riverdist[idx(x, z)]
    if h <= 1: return ("minecraft:sand", "minecraft:sand")
    if rd < 8 and h <= 4: return ("minecraft:gravel", "minecraft:dirt")
    sl = slope_at(x, z)
    if h >= 34 and sl <= 2: return ("minecraft:snow_block", "minecraft:dirt")
    if sl >= 3: return ("minecraft:stone", "minecraft:stone")
    return ("minecraft:grass_block", "minecraft:dirt")

TOPS = {}
for gx in range(-HALF, HALF + 1):
    for gz in range(-HALF, HALF + 1):
        TOPS[(gx, gz)] = top_kind(gx, gz)

# ---------------------------------------------------------------- structure dict
B = {}
def sb(x, y, z, st):
    B[(x, y, z)] = st
def sget(x, y, z):
    return B.get((x, y, z))

def st_stairs(name, facing, half="bottom"):
    return f"{name}[facing={facing},half={half},shape=straight,waterlogged=false]"
def st_slab(name, typ="bottom"):
    return f"{name}[type={typ},waterlogged=false]"
def st_log(name, axis="y"):
    return f"{name}[axis={axis}]"
def st_door(name, facing, half, hinge="left"):
    return f"{name}[facing={facing},half={half},hinge={hinge},open=false,powered=false]"
DIRS = ["north", "east", "south", "west"]
def rot_dir(d, k):
    return DIRS[(DIRS.index(d) + k) % 4]
def rot_state(st, k):
    if k == 0 or "[" not in st: return st
    name, rest = st.split("[", 1)
    props = dict(p.split("=") for p in rest.rstrip("]").split(",") if p)
    for key in ("facing",):
        if key in props and props[key] in DIRS: props[key] = rot_dir(props[key], k)
    if "axis" in props and k % 2 == 1:
        props["axis"] = "z" if props["axis"] == "x" else "x"
    return name + "[" + ",".join(f"{kk}={vv}" for kk, vv in props.items()) + "]"

def xf(x, z, w, d, k):
    if k == 0: return (x, z)
    if k == 1: return (d - 1 - z, x)
    if k == 2: return (w - 1 - x, d - 1 - z)
    return (z, w - 1 - x)

# ---- generic house (local coords, door on +z side, floor level y=0)
def build_house_local(w, d, floors, wall, trim, roof, door_x, L):
    def put(x, y, z, st): L[(x, y, z)] = st
    # foundation
    for x in range(w):
        for z in range(d):
            if x in (0, w-1) or z in (0, d-1):
                for y in (-3, -2, -1):
                    put(x, y, z, "minecraft:stone_bricks")
    floor_top = 3 if floors == 1 else 7   # top wall row (beam)
    def walls(y0, y1, win_y, beam_y):
        for x in range(w):
            for z in (0, d - 1):
                corner = x in (0, w - 1)
                door = (z == d - 1 and x == door_x)
                if door and y0 <= y1 and win_y - 1 <= y1 and y0 <= win_y:
                    # door opening handled below by outside skip
                    pass
                if corner:
                    put(x, win_y, z, st_log(trim))
                    continue
                if y == beam_y:
                    put(x, y, z, st_log(trim)); continue
                if door and y0 <= y <= win_y:
                    continue
                if y == win_y and x % 3 == 1 and not door:
                    put(x, y, z, trim + "_glass_pane" if False else "minecraft:glass_pane"); continue
                if wall == "minecraft:white_terracotta" and z in (0, d - 1) and x % 3 == 0 and y != win_y:
                    put(x, y, z, st_log(trim)); continue
                put(x, y, z, wall)
        for z in range(1, d - 1):
            for x in (0, w - 1):
                corner = z in (0, d - 1)
                if corner: continue
                if y == beam_y:
                    put(x, y, z, st_log(trim)); continue
                if y == win_y and z % 3 == 1:
                    put(x, y, z, "minecraft:glass_pane"); continue
                if wall == "minecraft:white_terracotta" and z % 3 == 0 and y != win_y:
                    put(x, y, z, st_log(trim)); continue
                put(x, y, z, wall)
    # floor 1
    for x in range(w):
        for z in range(d):
            put(x, 0, z, "minecraft:oak_planks")
    y = 0
    for yy in range(1, 4):
        walls(yy, yy, 2, 3) if False else None
    # (walls() uses closure y -- replaced below)
    L.clear()
    _house_impl(w, d, floors, wall, trim, roof, door_x, L)

def _house_impl(w, d, floors, wall, trim, roof, door_x, L):
    def put(x, y, z, st): L[(x, y, z)] = st
    for x in range(w):
        for z in range(d):
            if x in (0, w - 1) or z in (0, d - 1):
                for y in (-3, -2, -1): put(x, y, z, "minecraft:stone_bricks")
            put(x, 0, z, "minecraft:oak_planks")
    levels = [(1, 2, 3)] if floors == 1 else [(1, 2, 3), (5, 6, 7)]
    if floors == 2:
        for x in range(w):
            for z in range(d): put(x, 4, z, "minecraft:oak_planks")
    for (y0, win_y, beam_y) in levels:
        for yy in range(y0, beam_y + 1):
            for x in range(w):
                for z in (0, d - 1):
                    is_door = (z == d - 1 and x == door_x and yy in (1, 2))
                    if x in (0, w - 1):
                        put(x, yy, z, st_log(trim)); continue
                    if is_door: continue
                    if yy == beam_y:
                        put(x, yy, z, st_log(trim)); continue
                    if yy == win_y and x % 3 == 1:
                        put(x, yy, z, "minecraft:glass_pane"); continue
                    if wall == "minecraft:white_terracotta" and x % 3 == 1:
                        put(x, yy, z, st_log(trim)); continue
                    put(x, yy, z, wall)
            for z in range(1, d - 1):
                for x in (0, w - 1):
                    if yy == beam_y:
                        put(x, yy, z, st_log(trim)); continue
                    if yy == win_y and z % 3 == 1:
                        put(x, yy, z, "minecraft:glass_pane"); continue
                    if wall == "minecraft:white_terracotta" and z % 3 == 1:
                        put(x, yy, z, st_log(trim)); continue
                    put(x, yy, z, wall)
    top = levels[-1][2]
    # door (dark oak), front +z
    put(door_x, 1, d - 1, st_door("minecraft:dark_oak_door", "south", "lower", "left"))
    put(door_x, 2, d - 1, st_door("minecraft:dark_oak_door", "south", "upper", "left"))
    # gable roof, ridge along x
    lvl = 0
    # eaves overhang row
    for x in range(-1, w):
        put(x, top + 1, -1, st_stairs(roof, "north"))
        put(x, top + 1, d, st_stairs(roof, "south"))
    i = 0
    while True:
        zn, zs = i, d - 1 - i
        if zn > zs: break
        y = top + 2 + i
        for x in range(-1, w):
            if zn == zs:
                put(x, y, zn, st_slab(roof, "top"))
            else:
                put(x, y, zn, st_stairs(roof, "north"))
                put(x, y, zs, st_stairs(roof, "south"))
        # gable triangles at x=0 and x=w-1 (under roofline)
        for gx in (0, w - 1):
            for z in range(i + 1, d - 1 - i):
                if sget_local(L, gx, y - 1, z) is None:
                    put(gx, y - 1, z, wall)
        i += 1
        if zn >= zs: break
    ridge_y = top + 2 + (d // 2)
    # chimney
    cx0, cz0 = w - 2, d - 2
    for yy in range(1, ridge_y + 2):
        put(cx0, yy, cz0, "minecraft:bricks")
    put(cx0, ridge_y + 2, cz0, "minecraft:campfire")
    # interior bits
    put(1, 1, 1, "minecraft:crafting_table")
    put(w - 2, 1, 1, "minecraft:chest[facing=north,type=single,waterlogged=false]")

def sget_local(L, x, y, z):
    return L.get((x, y, z))

def house(cx, cz, w, d, floors, mat, rot=0, door_x=None):
    if door_x is None: door_x = w // 2
    wall, trim, roof = {
        "plaster": ("minecraft:white_terracotta", "minecraft:dark_oak_log", "minecraft:spruce_stairs"),
        "wood": ("minecraft:oak_planks", "minecraft:spruce_log", "minecraft:dark_oak_stairs"),
        "stone": ("minecraft:cobblestone", "minecraft:stone_bricks", "minecraft:spruce_stairs"),
        "spruce": ("minecraft:spruce_planks", "minecraft:dark_oak_log", "minecraft:dark_oak_stairs"),
    }[mat]
    roof_name = roof
    L = {}
    _house_impl(w, d, floors, wall, trim, roof_name, door_x, L)
    rw, rd = (w, d) if rot % 2 == 0 else (d, w)
    ox, oz = cx - rw // 2, cz - rd // 2
    base_y = h_at(cx, cz) + 1
    for (x, y, z), st in L.items():
        wx, wz = xf(x, z, w, d, rot)
        sb(ox + wx, base_y + y, oz + wz, rot_state(st, rot))
    # doorstep + path stub
    dx, dz = xf(door_x, d, w, d, rot)  # one cell outside front
    wx, wz = ox + dx, oz + dz
    if -HALF <= wx <= HALF and -HALF <= wz <= HALF:
        sb(wx, h_at(wx, wz), wz, "minecraft:gravel")
        sb(wx, base_y, wz, st_slab("minecraft:stone_slab", "bottom"))

# ---- helpers for axis-aligned custom buildings
def rect_wall(x0, z0, x1, z1, y0, y1, mat, skip=None):
    for x in range(x0, x1 + 1):
        for z in range(z0, z1 + 1):
            if x == x0 or x == x1 or z == z0 or z == z1:
                for y in range(y0, y1 + 1):
                    if skip and skip(x, y, z): continue
                    sb(x, y, z, mat)
def fill_floor(x0, z0, x1, z1, y, mat):
    for x in range(x0, x1 + 1):
        for z in range(z0, z1 + 1): sb(x, y, z, mat)
def gable_roof_ns(x0, z0, x1, z1, y_top, mat):
    """ridge along z (north-south), slopes face west/east; spans x0..x1"""
    w = x1 - x0 + 1
    cx = (x0 + x1) // 2
    for x in range(x0 - 1, x1 + 2):
        sb(x, y_top + 1, z0 - 1, st_stairs(mat, "west"))
        sb(x, y_top + 1, z1 + 1, st_stairs(mat, "east"))
    # slopes: inset from both sides; gable fill on z ends handled by caller walls
    i = 0
    while True:
        xl, xr = x0 + i, x1 - i
        if xl > xr: break
        y = y_top + 2 + i
        for z in range(z0, z1 + 1):
            if xl == xr:
                sb(xl, y, z, st_slab(mat.replace("_stairs", "_slab"), "top"))
            else:
                sb(xl, y, z, st_stairs(mat, "west"))
                sb(xr, y, z, st_stairs(mat, "east"))
        i += 1
        if xl >= xr: break
def gable_fill_ends(x0, z0, x1, z1, y_top, mat, axis="z"):
    # fill triangles at the two gable ends (z=z0,z1 rows) under roof for ridge-along-z
    w = x1 - x0 + 1
    i = 0
    while True:
        xl, xr = x0 + i, x1 - i
        if xl > xr: break
        y = y_top + 2 + i - 1
        for ze in (z0, z1):
            for x in range(xl + 1, xr):
                if sget(x, y, ze) is None: sb(x, y, ze, mat)
        i += 1
        if xl >= xr: break

# ---------------------------------------------------------------- roads
ROAD = set()
def stamp_road(pts, width=3, mat="minecraft:gravel"):
    offs = list(range(-(width//2), width//2 + 1)) if width % 2 == 1 else list(range(0, width))
    for i in range(len(pts) - 1):
        ax, az = pts[i]; bx, bz = pts[i+1]
        L = max(abs(bx-ax), abs(bz-az))
        steps = int(L * 2) + 1
        dx, dz = (bx - ax) / max(1, L), (bz - az) / max(1, L)
        px_, pz_ = -dz, dx
        for s in range(steps + 1):
            cx = ax + (bx - ax) * s / steps; cz = az + (bz - az) * s / steps
            for o in offs:
                x, z = int(round(cx + px_ * o)), int(round(cz + pz_ * o))
                if -HALF <= x <= HALF and -HALF <= z <= HALF:
                    ROAD.add((x, z))
                    sb(x, h_at(x, z), z, mat)
stamp_road([(-190, 184), (-120, 150), (-40, 105), (12, 52), (16, 40)])          # замок -> город
stamp_road([(48, 34), (120, -40), (175, -130), (202, -178)])                    # город -> деревня 1
stamp_road([(40, 14), (-80, -30), (-180, -80), (-238, -112)])                   # город -> деревня 2
stamp_road([(30, 60), (8, 200), (-16, 300), (-38, 392), (-52, 448)])            # город -> гавань (юг)
stamp_road([(222, -150), (228, -40), (216, 70), (208, 126)])                    # деревня1 -> озеро
stamp_road([(196, -168), (80, -228), (-90, -252), (-238, -258)], width=2, mat="minecraft:stone")  # горная тропа

# bridges where the harbor road crosses the river
def build_bridge_along(pts):
    # sample road centreline; find runs with h<0
    cells = []
    for i in range(len(pts) - 1):
        ax, az = pts[i]; bx, bz = pts[i+1]
        L = max(abs(bx-ax), abs(bz-az)); steps = int(L * 2) + 1
        dx, dz = (bx - ax) / max(1, L), (bz - az) / max(1, L)
        for s in range(steps + 1):
            x, z = int(round(ax + (bx-ax)*s/steps)), int(round(az + (bz-az)*s/steps))
            if not cells or cells[-1] != (x, z): cells.append((x, z))
    run = []
    def flush(run):
        if len(run) < 2: return
        x0, z0 = run[0]; x1, z1 = run[-1]
        deck_y = max(h_at(x0, z0), h_at(x1, z1)) + 1
        deck_y = max(deck_y, 2)
        # direction at mid
        mx, mz = run[len(run)//2]
        for (x, z) in run:
            for o in (-2, -1, 0, 1, 2):
                # perpendicular approx from local segment (use global x/z offsets by run heading)
                pass
        # simpler: use axis of dominant movement
        dx = x1 - x0; dz = z1 - z0
        horiz = abs(dx) >= abs(dz)
        for (x, z) in run:
            offs = [(0, o) for o in (-2, -1, 0, 1, 2)] if horiz else [(o, 0) for o in (-2, -1, 0, 1, 2)]
            for (ox_, oz_) in offs:
                sb(x + ox_, deck_y, z + oz_, "minecraft:stone_bricks")
            for o in (-2, 2):
                ox_, oz_ = (0, o) if horiz else (o, 0)
                sb(x + ox_, deck_y + 1, z + oz_, "minecraft:oak_fence")
        for idxr in (0, len(run)//2, len(run) - 1):
            x, z = run[idxr]
            for yy in range(h_at(x, z), deck_y):
                sb(x, yy, z, "minecraft:stone_bricks")
    for c in cells:
        if h_at(*c) < 0:
            run.append(c)
        else:
            flush(run); run = []
    flush(run)
build_bridge_along([(30, 60), (8, 200), (-16, 300), (-38, 392), (-52, 448)])

# ---------------------------------------------------------------- castle
def cyl_ring(cx, cz, r, y, mat, skip=None):
    r2 = r * r
    for x in range(cx - int(r) - 1, cx + int(r) + 2):
        for z in range(cz - int(r) - 1, cz + int(r) + 2):
            d = math.hypot(x - cx, z - cz)
            if r - 1.15 <= d <= r + 0.15:
                if skip and skip(x, y, z): continue
                sb(x, y, z, mat)
def cyl_disc(cx, cz, r, y, mat):
    for x in range(cx - int(r) - 1, cx + int(r) + 2):
        for z in range(cz - int(r) - 1, cz + int(r) + 2):
            if math.hypot(x - cx, z - cz) <= r: sb(x, y, z, mat)
def cone_roof(cx, cz, r, ytop, mat_stairs, mat_slab):
    i = 0
    while True:
        rr = r - i * 0.95
        if rr < 0.8: break
        y = ytop + 1 + i
        for x in range(cx - int(r) - 1, cx + int(r) + 2):
            for z in range(cz - int(r) - 1, cz + int(r) + 2):
                d = math.hypot(x - cx, z - cz)
                if rr - 1.15 <= d <= rr + 0.15:
                    # facing outward by dominant axis
                    if abs(x - cx) >= abs(z - cz):
                        f = "east" if x > cx else "west"
                    else:
                        f = "south" if z > cz else "north"
                    sb(x, y, z, st_stairs(mat_stairs, f))
        i += 1
    sb(cx, ytop + i + 1, cz, "minecraft:oak_fence")
    sb(cx, ytop + i + 2, cz, "minecraft:lantern")

CASTLE_Y = 20  # floor level (pad 19 + 1)
CX0, CX1, CZ0, CZ1 = -228, -152, 124, 176
def castle_wall_skip(x, y, z):
    # gate opening south wall (z=CZ1), x -193..-187, y 20..25
    return z == CZ1 and -193 <= x <= -187 and CASTLE_Y <= y <= CASTLE_Y + 5
for x in range(CX0, CX1 + 1):
    for z in range(CZ0, CZ1 + 1):
        ring = (x in (CX0, CX0+1, CX1-1, CX1)) or (z in (CZ0, CZ0+1, CZ1-1, CZ1))
        if not ring: continue
        for y in range(CASTLE_Y, CASTLE_Y + 10):
            if castle_wall_skip(x, y, z): continue
            sb(x, y, z, "minecraft:stone_bricks")
# merlons on outer ring
for x in range(CX0, CX1 + 1):
    for z in range(CZ0, CZ1 + 1):
        outer = x in (CX0, CX1) or z in (CZ0, CZ1)
        if outer and (x + z) % 2 == 0:
            sb(x, CASTLE_Y + 10, z, "minecraft:stone_bricks")
# corner towers
for (tx, tz) in [(CX0, CZ0), (CX1, CZ0), (CX0, CZ1), (CX1, CZ1)]:
    for y in range(CASTLE_Y - 2, CASTLE_Y + 15):
        cyl_ring(tx, tz, 5, y, "minecraft:stone_bricks",
                 skip=lambda x, y, z: y in (CASTLE_Y + 6, CASTLE_Y + 11) and False)
    cyl_disc(tx, tz, 5, CASTLE_Y + 15, "minecraft:stone_bricks")
    cone_roof(tx, tz, 5.6, CASTLE_Y + 15, "minecraft:spruce_stairs", "minecraft:spruce_slab")
# gatehouse towers
for tx in (-197, -183):
    for y in range(CASTLE_Y - 2, CASTLE_Y + 12):
        cyl_ring(tx, CZ1, 3.4, y, "minecraft:stone_bricks")
    cyl_disc(tx, CZ1, 3.4, CASTLE_Y + 12, "minecraft:stone_bricks")
    cone_roof(tx, CZ1, 4.0, CASTLE_Y + 12, "minecraft:spruce_stairs", "minecraft:spruce_slab")
# gate doors + portcullis
for gx, hinge in [(-191, "left"), (-190, "right")]:
    sb(gx, CASTLE_Y, CZ1, st_door("minecraft:dark_oak_door", "south", "lower", hinge))
    sb(gx, CASTLE_Y + 1, CZ1, st_door("minecraft:dark_oak_door", "south", "upper", hinge))
for gx in range(-193, -186):
    for yy in range(CASTLE_Y + 2, CASTLE_Y + 6):
        sb(gx, yy, CZ1, "minecraft:iron_bars")
# keep
KX0, KX1, KZ0, KZ1 = -199, -181, 131, 145
for x in range(KX0, KX1 + 1):
    for z in range(KZ0, KZ1 + 1):
        if x in (KX0, KX1) or z in (KZ0, KZ1):
            for y in range(CASTLE_Y, CASTLE_Y + 18):
                # windows
                win = (y in (CASTLE_Y + 7, CASTLE_Y + 8, CASTLE_Y + 13, CASTLE_Y + 14)) and ((x % 5 == 2) if z in (KZ0, KZ1) else (z % 5 == 2))
                if z == KZ1 and -192 <= x <= -188 and y < CASTLE_Y + 3:
                    continue  # entrance
                if win:
                    sb(x, y, z, "minecraft:glass_pane"); continue
                sb(x, y, z, "minecraft:stone_bricks")
                # banners on south face
                if z == KZ1 and x in (-196, -195, -185, -184) and CASTLE_Y + 9 <= y <= CASTLE_Y + 12:
                    sb(x, y, z, "minecraft:red_wool")
for (tx, tz) in [(KX0, KZ0), (KX1, KZ0), (KX0, KZ1), (KX1, KZ1)]:
    for y in range(CASTLE_Y, CASTLE_Y + 22):
        cyl_ring(tx, tz, 2.6, y, "minecraft:stone_bricks")
    cyl_disc(tx, tz, 2.6, CASTLE_Y + 22, "minecraft:stone_bricks")
    cone_roof(tx, tz, 3.2, CASTLE_Y + 22, "minecraft:spruce_stairs", "minecraft:spruce_slab")
fill_floor(KX0, KZ0, KX1, KZ1, CASTLE_Y + 18, "minecraft:oak_planks")
# keep pyramid roof
for i in range(5):
    shrink = i * 2
    y = CASTLE_Y + 19 + i
    for x in range(KX0 - 1 + shrink, KX1 + 2 - shrink):
        for z in range(KZ0 - 1 + shrink, KZ1 + 2 - shrink):
            if x in (KX0 - 1 + shrink, KX1 + 1 - shrink) or z in (KZ0 - 1 + shrink, KZ1 + 1 - shrink):
                if z == KZ0 - 1 + shrink: f = "north"
                elif z == KZ1 + 1 - shrink: f = "south"
                elif x == KX0 - 1 + shrink: f = "west"
                else: f = "east"
                sb(x, y, z, st_stairs("minecraft:spruce_stairs", f))
sb(-190, CASTLE_Y + 24, 138, "minecraft:gold_block")
# keep doors + steps
sb(-191, CASTLE_Y, KZ1, st_door("minecraft:dark_oak_door", "south", "lower", "left"))
sb(-191, CASTLE_Y + 1, KZ1, st_door("minecraft:dark_oak_door", "south", "upper", "left"))
sb(-190, CASTLE_Y, KZ1, st_door("minecraft:dark_oak_door", "south", "lower", "right"))
sb(-190, CASTLE_Y + 1, KZ1, st_door("minecraft:dark_oak_door", "south", "upper", "right"))
# courtyard floor + well + chapel + stables + barracks + targets
fill_floor(CX0 + 2, CZ0 + 2, CX1 - 2, CZ1 - 2, CASTLE_Y - 1, "minecraft:cobblestone")
house(-214, 141, 10, 22, 2, "stone", rot=1, door_x=5)   # barracks along west wall, door east
# chapel inside SE
rect_wall(-172, 158, -164, 170, CASTLE_Y, CASTLE_Y + 6, "minecraft:stone_bricks",
          skip=lambda x, y, z: z == 170 and x in (-169, -168) and y < CASTLE_Y + 3)
gable_roof_ns(-172, 158, -164, 170, CASTLE_Y + 6, "minecraft:dark_oak_stairs")
gable_fill_ends(-172, 158, -164, 170, CASTLE_Y + 6, "minecraft:stone_bricks")
sb(-169, CASTLE_Y, 170, st_door("minecraft:dark_oak_door", "south", "lower", "left"))
sb(-169, CASTLE_Y + 1, 170, st_door("minecraft:dark_oak_door", "south", "upper", "left"))
sb(-168, CASTLE_Y, 170, st_door("minecraft:dark_oak_door", "south", "lower", "right"))
sb(-168, CASTLE_Y + 1, 170, st_door("minecraft:dark_oak_door", "south", "upper", "right"))
# stables SW inside
for (px, pz) in [(-216, 162), (-208, 162), (-216, 170), (-208, 170)]:
    for y in range(CASTLE_Y, CASTLE_Y + 4): sb(px, y, pz, st_log("minecraft:oak_log"))
fill_floor(-217, 161, -207, 171, CASTLE_Y + 4, "minecraft:oak_planks")
for bx in range(-215, -209):
    if bx % 2 == 0: sb(bx, CASTLE_Y + 1, 165, "minecraft:hay_block")
# well in courtyard
def well(cx, cz, base_y):
    for dx in (-1, 0, 1):
        for dz in (-1, 0, 1):
            if dx == 0 and dz == 0:
                sb(cx, base_y, cz, "minecraft:water")
            else:
                sb(cx + dx, base_y, cz + dz, "minecraft:stone_bricks")
                if (dx, dz) in [(-1,-1),(-1,1),(1,-1),(1,1)]:
                    sb(cx + dx, base_y + 1, cz + dz, "minecraft:stone_bricks")
    for (dx, dz) in [(-1,-1),(1,1)]:
        sb(cx + dx, base_y + 2, cz + dz, st_log("minecraft:oak_log"))
        sb(cx + dx, base_y + 3, cz + dz, st_log("minecraft:oak_log"))
    for dx in range(-2, 3):
        sb(cx + dx, base_y + 4, cz - 1, st_slab("minecraft:oak_slab", "bottom"))
        sb(cx + dx, base_y + 4, cz + 1, st_slab("minecraft:oak_slab", "bottom"))
    sb(cx, base_y + 4, cz, st_slab("minecraft:oak_slab", "top"))
well(-190, 152, CASTLE_Y)
# archery targets
for tz in (158, 162, 166):
    sb(-224, CASTLE_Y, tz, st_log("minecraft:oak_log"))
    sb(-224, CASTLE_Y + 1, tz, st_log("minecraft:oak_log"))
    sb(-224, CASTLE_Y + 1, tz, "minecraft:target")
# tents east of castle outside wall
def tent(cx, cz):
    y0 = h_at(cx, cz) + 1
    rect_wall(cx-2, cz-2, cx+2, cz+2, y0, y0+2, "minecraft:white_terracotta",
              skip=lambda x, y, z: z == cz+2 and x == cx and y < y0+2)
    for i, rr in enumerate([2, 1]):
        y = y0 + 3 + i
        for x in range(cx-rr- (0 if i else 0), cx+rr+1):
            for z in range(cz-rr, cz+rr+1):
                if abs(x-cx) in (rr,) or abs(z-cz) in (rr,):
                    pass
        # simple pyramid ring via slabs
        for x in range(cx-rr, cx+rr+1):
            sb(x, y, cz-rr, st_stairs("minecraft:spruce_stairs", "north"))
            sb(x, y, cz+rr, st_stairs("minecraft:spruce_stairs", "south"))
        for z in range(cz-rr+1, cz+rr):
            sb(cx-rr, y, z, st_stairs("minecraft:spruce_stairs", "west"))
            sb(cx+rr, y, z, st_stairs("minecraft:spruce_stairs", "east"))
    sb(cx, y0 + 5, cz, st_log("minecraft:spruce_log"))
tent(-138, 148); tent(-136, 160)

# ---------------------------------------------------------------- town
TY = 12  # floor level (pad 11 + 1)
# plaza
for x in range(13, 48):
    for z in range(17, 51):
        if x in (13, 47) or z in (17, 50):
            sb(x, h_at(x, z), z, "minecraft:stone_bricks")
        else:
            sb(x, h_at(x, z), z, "minecraft:cobblestone")
well(30, 34, TY - 1)
# market stalls
def stall(cx, cz, canvas):
    y0 = h_at(cx, cz) + 1
    for (dx, dz) in [(-1,-1),(-1,1),(1,-1),(1,1)]:
        sb(cx+dx, y0, cz+dz, st_log("minecraft:oak_log"))
        sb(cx+dx, y0+1, cz+dz, st_log("minecraft:oak_log"))
    for dx in range(-2, 3):
        for dz in range(-2, 3):
            sb(cx+dx, y0+2, cz+dz, st_slab(canvas, "bottom"))
    sb(cx, y0, cz, "minecraft:oak_planks")
    sb(cx-1, y0, cz, "minecraft:barrel")
    sb(cx+1, y0, cz, "minecraft:pumpkin")
stall(20, 23, "minecraft:red_wool"); stall(41, 23, "minecraft:white_wool")
stall(20, 45, "minecraft:blue_wool"); stall(41, 45, "minecraft:green_wool")
# houses around town
house(0, 6, 11, 9, 2, "plaster", rot=0)
house(16, 6, 10, 9, 1, "wood", rot=0)
house(32, 5, 12, 10, 2, "stone", rot=0)
house(44, 2, 9, 8, 1, "wood", rot=0)
house(2, 62, 11, 9, 2, "wood", rot=2)
house(18, 62, 10, 10, 1, "plaster", rot=2)
house(34, 62, 12, 9, 2, "stone", rot=2)
house(50, 62, 10, 9, 1, "wood", rot=2)
house(-4, 22, 9, 11, 1, "stone", rot=1)
house(-4, 38, 9, 10, 2, "plaster", rot=1)
house(64, 20, 9, 11, 2, "wood", rot=3)
house(64, 38, 9, 10, 1, "plaster", rot=3)
house(-8, 54, 10, 9, 1, "stone", rot=2)   # кузница (достройка ниже)
house(66, 54, 13, 11, 2, "plaster", rot=3)  # постоялый двор
# blacksmith annex: forge
for (px, pz) in [(-12, 58), (-4, 58)]:
    for yy in range(TY, TY + 3): sb(px, yy, pz, st_log("minecraft:dark_oak_log"))
fill_floor(-13, 57, -3, 59, TY + 3, "minecraft:stone_bricks")
sb(-8, TY + 1, 58, "minecraft:campfire")
sb(-8, TY + 1, 57, "minecraft:anvil")
sb(-6, TY, 58, "minecraft:water_cauldron[level=3]")
sb(-10, TY, 58, "minecraft:crafting_table")
# church
CHY = TY
def church(cx, cz):
    x0, x1, z0, z1 = cx - 6, cx + 6, cz - 12, cz + 12
    wall_h = 9
    def skip(x, y, z):
        if z == z1 and abs(x - cx) <= 1 and y < CHY + 3: return True   # entrance south
        if x in (x0, x1) and (z - cz) % 6 == 0 and CHY + 3 <= y <= CHY + 6: return True  # windows
        return False
    rect_wall(x0, z0, x1, z1, CHY, CHY + wall_h - 1, "minecraft:stone_bricks", skip=skip)
    for x in range(x0, x1 + 1):
        for z in range(z0, z1 + 1):
            if x in (x0, x1) and (z - cz) % 6 == 0:
                for y in range(CHY + 3, CHY + 7):
                    sb(x, y, z, "minecraft:white_stained_glass_pane" if y in (CHY+3, CHY+6) else "minecraft:light_blue_stained_glass_pane")
    # buttresses
    for z in range(z0 + 3, z1, 6):
        for xx in (x0 - 1, x0 - 2, x1 + 1, x1 + 2):
            hh = 5 if abs(xx - (x0-1)) < 2 or True else 3
            top = CHY + 5 if xx in (x0 - 1, x1 + 1) else CHY + 3
            for y in range(CHY, top + 1): sb(xx, y, z, "minecraft:stone_bricks")
    gable_roof_ns(x0, z0, x1, z1, CHY + wall_h - 1, "minecraft:dark_oak_stairs")
    gable_fill_ends(x0, z0, x1, z1, CHY + wall_h - 1, "minecraft:stone_bricks")
    fill_floor(x0, z0, x1, z1, CHY - 1, "minecraft:stone_bricks")
    # tower at south front
    tx0, tx1, tz1 = cx - 3, cx + 3, z1 + 4
    tz0 = tz1 - 6
    def tskip(x, y, z):
        if z == tz1 and abs(x - cx) <= 1 and y < CHY + 3: return True
        if z == tz1 and y in (CHY + 15, CHY + 16, CHY + 17) and abs(x - cx) <= 1: return True
        return False
    rect_wall(tx0, tz0, tx1, tz1, CHY, CHY + 19, "minecraft:stone_bricks", skip=tskip)
    for x in range(cx - 1, cx + 2):
        for y in range(CHY + 15, CHY + 18):
            sb(x, y, tz1, "minecraft:white_stained_glass_pane")
    # rose window on tower south face
    for dx in range(-2, 3):
        for dy in range(9, 14):
            if math.hypot(dx, dy - 11) <= 2.2:
                sb(cx + dx, CHY + dy, tz1, "minecraft:red_stained_glass_pane" if (dx + dy) % 2 else "minecraft:blue_stained_glass_pane")
    fill_floor(tx0, tz0, tx1, tz1, CHY + 20, "minecraft:stone_bricks")
    cone_roof(cx, (tz0 + tz1)//2, 4.4, CHY + 20, "minecraft:spruce_stairs", "minecraft:spruce_slab")
    # doors
    sb(cx - 1, CHY, tz1, st_door("minecraft:dark_oak_door", "south", "lower", "left"))
    sb(cx - 1, CHY + 1, tz1, st_door("minecraft:dark_oak_door", "south", "upper", "left"))
    sb(cx, CHY, tz1, st_door("minecraft:dark_oak_door", "south", "lower", "right"))
    sb(cx, CHY + 1, tz1, st_door("minecraft:dark_oak_door", "south", "upper", "right"))
    for dx in (-1, 0, 1):
        sb(cx + dx, CHY - 1, tz1 + 1, st_slab("minecraft:stone_slab", "bottom"))
    # altar + pews
    sb(cx, CHY, z0 + 2, "minecraft:gold_block")
    sb(cx, CHY + 1, z0 + 2, "minecraft:lantern")
    for rz in range(cz - 6, cz + 8, 3):
        for (px0, px1) in [(cx - 5, cx - 2), (cx + 2, cx + 5)]:
            for px in range(px0, px1 + 1):
                sb(px, CHY, rz, "minecraft:oak_fence")
                sb(px, CHY + 1, rz, st_slab("minecraft:oak_slab", "bottom"))
church(56, -4)
# graveyard behind church
for x in range(48, 65):
    for yy in (TY,):
        sb(x, yy, -30, "minecraft:cobblestone_wall")
        sb(x, yy, -18, "minecraft:cobblestone_wall")
for z in range(-30, -17):
    sb(48, TY, z, "minecraft:cobblestone_wall"); sb(64, TY, z, "minecraft:cobblestone_wall")
for _ in range(14):
    gx = RNG.randint(50, 62); gz = RNG.randint(-28, -20)
    sb(gx, TY, gz, "minecraft:cobblestone_wall")
    sb(gx, TY + 1, gz, st_slab("minecraft:stone_slab", "bottom"))
    if RNG.random() < 0.4: sb(gx + 1, TY, gz + 1, "minecraft:dead_bush")
# lamps
def lamp(x, z):
    y0 = h_at(x, z)
    sb(x, y0 + 1, z, "minecraft:oak_fence")
    sb(x, y0 + 2, z, "minecraft:oak_fence")
    sb(x, y0 + 3, z, "minecraft:lantern")
for (lx, lz) in [(15,19),(45,19),(15,48),(45,48),(30,17),(30,50),(-190,180),(-190,186),(56,14),(56,18),(-196,182),(-184,182)]:
    lamp(lx, lz)
# signposts
def signpost(x, z, arms):
    y0 = h_at(x, z)
    sb(x, y0 + 1, z, st_log("minecraft:oak_log"))
    sb(x, y0 + 2, z, st_log("minecraft:oak_log"))
    sb(x, y0 + 3, z, st_log("minecraft:oak_log"))
    for (dx, dz) in arms:
        for s in (1, 2):
            sb(x + dx * s, y0 + 3, z + dz * s, st_slab("minecraft:oak_slab", "bottom"))
signpost(16, 48, [(0,-1),(1,0)])
signpost(-190, 188, [(0,1)])
signpost(214, 60, [(0,-1),(0,1)])
signpost(202, -178, [(0,1),(-1,0)])

# ---------------------------------------------------------------- villages & farms
def farm(x0, z0, x1, z1, crop):
    y = h_at((x0+x1)//2, (z0+z1)//2)
    for x in range(x0, x1 + 1):
        for z in range(z0, z1 + 1):
            sb(x, h_at(x, z), z, "minecraft:farmland[moisture=7]")
            sb(x, h_at(x, z) + 1, z, crop)
    # irrigation ditch at north edge
    for x in range(x0, x1 + 1):
        sb(x, h_at(x, z0 - 1), z0 - 1, "minecraft:water")
house(192, -206, 9, 8, 1, "wood", rot=1)
house(192, -174, 9, 8, 1, "plaster", rot=3)
house(228, -206, 9, 8, 2, "wood", rot=3)
house(228, -176, 9, 8, 1, "stone", rot=1)
house(205, -212, 10, 8, 1, "wood", rot=0)
house(205, -168, 10, 8, 1, "plaster", rot=2)
well(210, -190, h_at(210, -190))
farm(176, -232, 193, -221, "minecraft:wheat[age=7]")
farm(192, -156, 207, -145, "minecraft:carrots[age=7]")
farm(234, -182, 247, -172, "minecraft:potatoes[age=7]")
for x in range(218, 232):
    for z in range(-208, -200):
        if RNG.random() < 0.75: sb(x, h_at(x, z) + 1, z, "minecraft:pumpkin")
# barn
BY = h_at(242, -196) + 1
rect_wall(236, -204, 248, -188, BY, BY + 5, "minecraft:oak_planks",
          skip=lambda x, y, z: z == -204 and x in (241, 242, 243) and y < BY + 4)
gable_roof_ns(236, -204, 248, -188, BY + 5, "minecraft:dark_oak_stairs")
gable_fill_ends(236, -204, 248, -188, BY + 5, "minecraft:oak_planks")
fill_floor(236, -204, 248, -188, BY, "minecraft:dirt")
for (bx, bz) in [(240,-198),(244,-194),(240,-190)]:
    sb(bx, BY + 1, bz, "minecraft:hay_block"); sb(bx, BY + 2, bz, "minecraft:hay_block")
sb(241, BY, -204, "minecraft:spruce_fence_gate[facing=south,in_wall=false,open=false,powered=false]")
sb(242, BY, -204, "minecraft:spruce_fence_gate[facing=south,in_wall=false,open=false,powered=false]")
sb(243, BY, -204, "minecraft:spruce_fence_gate[facing=south,in_wall=false,open=false,powered=false]")
# windmill
WMX, WMZ = 252, -220
WY = h_at(WMX, WMZ) + 1
for i in range(13):
    y = WY + i
    r = 4.6 - i * 0.16
    for x in range(WMX - 6, WMX + 7):
        for z in range(WMZ - 6, WMZ + 7):
            d = math.hypot(x - WMX, z - WMZ)
            if abs(d - r) < 0.75:
                if z == WMZ + int(round(r)) and abs(x - WMX) <= 1 and y < WY + 3: continue
                if y in (WY + 5, WY + 9) and x == WMX + int(round(r)) and z == WMZ: continue
                sb(x, y, z, "minecraft:stone_bricks" if i % 3 else "minecraft:cobblestone")
    if i == 0: cyl_disc(WMX, WMZ, 4.6, y, "minecraft:oak_planks")
cone_roof(WMX, WMZ, 5.2, WY + 12, "minecraft:spruce_stairs", "minecraft:spruce_slab")
sb(WMX, WY, WMZ + 5, st_door("minecraft:oak_door", "south", "lower", "left"))
sb(WMX, WY + 1, WMZ + 5, st_door("minecraft:oak_door", "south", "upper", "left"))
sb(WMX + 5, WY + 5, WMZ, "minecraft:glass_pane")
# blades (X shape, facing south-east diagonal plane at z front)
hub_y = WY + 10
for (dx, dz) in [(1,1),(1,-1),(-1,1),(-1,-1)]:
    for s in range(1, 7):
        bx, bz = WMX + dx * s, WMZ + 5 + dz * s
        by = hub_y + (s if dz > 0 else -s) * 0 + (s if (dx, dz) in [(1,1),(-1,-1)] else -s)
        # diagonal in x/y plane at fixed z front offset by depth step small
        by = hub_y + (s if (dx * dz) > 0 else -s)
        bz = WMZ + 5
        sb(bx, by, bz, "minecraft:oak_planks")
        if s >= 4:
            sb(bx + (1 if dx > 0 else -1), by, bz, st_slab("minecraft:oak_slab", "bottom"))
sb(WMX, hub_y, WMZ + 5, st_log("minecraft:spruce_log", "z"))
# village 2
house(-278, -132, 9, 8, 1, "spruce", rot=1)
house(-278, -108, 9, 8, 1, "wood", rot=3)
house(-244, -134, 9, 8, 1, "plaster", rot=1)
house(-244, -106, 9, 8, 2, "wood", rot=3)
house(-260, -88, 10, 8, 1, "wood", rot=0)
well(-260, -120, h_at(-260, -120))
# sawmill + log piles + charcoal
SY = h_at(-232, -92) + 1
for (px, pz) in [(-238,-98),(-226,-98),(-238,-86),(-226,-86)]:
    for yy in range(SY, SY + 3): sb(px, yy, pz, st_log("minecraft:oak_log"))
fill_floor(-239, -99, -225, -85, SY + 3, "minecraft:spruce_planks")
for lx in range(-236, -229):
    for li in range(3):
        sb(lx, SY + li, -102 + (1 if li == 1 else 0), st_log("minecraft:oak_log", "x"))
        sb(lx, SY + li, -103 + (1 if li == 1 else 0), st_log("minecraft:spruce_log", "x"))
for (sx, sz) in [(-220,-100),(-218,-94),(-222,-88)]:
    sb(sx, SY, sz, st_log("minecraft:oak_log")); sb(sx, SY + 1, sz, st_slab("minecraft:oak_slab", "top"))
# charcoal mound
CBY = h_at(-284, -148)
for i, rr in enumerate([2, 1]):
    for x in range(-284 - rr, -284 + rr + 1):
        for z in range(-148 - rr, -148 + rr + 1):
            if abs(x + 284) + abs(z + 148) <= rr + (1 if i == 0 else 0):
                sb(x, CBY + 1 + i, z, "minecraft:coal_block")
# town south fields + pasture
farm(-38, 118, -19, 131, "minecraft:wheat[age=7]")
farm(52, 118, 67, 129, "minecraft:carrots[age=7]")
def fence_rect(x0, z0, x1, z1, mat="minecraft:oak_fence"):
    y_at = lambda x, z: h_at(x, z) + 1
    for x in range(x0, x1 + 1):
        sb(x, y_at(x, z0), z0, mat); sb(x, y_at(x, z1), z1, mat)
    for z in range(z0 + 1, z1):
        sb(x0, y_at(x0, z), z, mat); sb(x1, y_at(x1, z), z, mat)
    for (cx_, cz_) in [(x0,z0),(x0,z1),(x1,z0),(x1,z1)]:
        sb(cx_, y_at(cx_, cz_), cz_, st_log("minecraft:oak_log"))
fence_rect(-72, 88, -54, 102)
for (hx, hz) in [(-66, 94), (-60, 98)]:
    sb(hx, h_at(hx, hz) + 1, hz, "minecraft:hay_block")
fence_rect(230, -166, 243, -156)
# lake ruin tower
def ruin(cx, cz, r, hbase, seed):
    rng = random.Random(seed)
    y0 = h_at(cx, cz)
    heights = {}
    for x in range(cx - int(r) - 1, cx + int(r) + 2):
        for z in range(cz - int(r) - 1, cz + int(r) + 2):
            d = math.hypot(x - cx, z - cz)
            if r - 1.15 <= d <= r + 0.15:
                ang = math.atan2(z - cz, x - cx)
                hh = int(hbase * (0.55 + 0.45 * math.sin(ang * 2 + seed)) + rng.uniform(-1, 1.5))
                if rng.random() < 0.18: hh = max(2, hh - 4)
                heights[(x, z)] = max(2, hh)
                for y in range(y0, y0 + hh):
                    mat = "minecraft:mossy_stone_bricks" if rng.random() < 0.3 else "minecraft:stone_bricks"
                    sb(x, y, z, mat)
            elif d < r - 1:
                if rng.random() < 0.35: sb(x, y0, z, "minecraft:cobblestone")
                if rng.random() < 0.12: sb(x, y0 + 1, z, "minecraft:cobblestone")
ruin(196, 196, 4.2, 9, 7)
ruin(-250, -255, 4.6, 12, 11)
# harbor dock: extend from road end seaward
def find_dock_start():
    x, z = -52, 448
    dx, dz = -14, 56
    L = math.hypot(dx, dz); dx, dz = dx / L, dz / L
    for s in range(0, 90):
        nx, nz = int(round(x + dx * s)), int(round(z + dz * s))
        if h_at(nx, nz) < 0: return (nx, nz, dx, dz)
    return (x, z, dx, dz)
DKX, DKZ, DDX, DDZ = find_dock_start()
deck_y = 2
for s in range(-3, 17):
    cx = int(round(DKX + DDX * s)); cz = int(round(DKZ + DDZ * s))
    px_, pz_ = -DDZ, DDX
    for o in (-1.5, -0.5, 0.5, 1.5):
        x, z = int(round(cx + px_ * o)), int(round(cz + pz_ * o))
        sb(x, deck_y, z, "minecraft:oak_planks")
    if s % 3 == 0:
        for o in (-1.5, 1.5):
            x, z = int(round(cx + px_ * o)), int(round(cz + pz_ * o))
            for yy in range(h_at(x, z), deck_y):
                sb(x, yy, z, st_log("minecraft:oak_log"))
    if s in (2, 15):
        for o in (-1.5, 1.5):
            x, z = int(round(cx + px_ * o)), int(round(cz + pz_ * o))
            sb(x, deck_y + 1, z, "minecraft:oak_fence")
            if s == 15: sb(x, deck_y + 2, z, "minecraft:lantern")
# crane at dock start
crx, crz = int(round(DKX - DDX * 1)), int(round(DKZ - DDZ * 1))
for yy in range(deck_y, deck_y + 6): sb(crx, yy, crz, st_log("minecraft:oak_log"))
for s in range(1, 5):
    sb(crx + int(round(DDX * s)), deck_y + 5, crz + int(round(DDZ * s)), st_log("minecraft:oak_log", "z" if abs(DDX) > abs(DDZ) else "x"))
sb(crx + int(round(DDX * 4)), deck_y + 4, crz + int(round(DDZ * 4)), "minecraft:oak_fence")
sb(crx + int(round(DDX * 4)), deck_y + 3, crz + int(round(DDZ * 4)), "minecraft:barrel")
for (bx, bz) in [(DKX - 1, DKZ), (DKX + 1, DKZ + 1)]:
    sb(bx, deck_y + 1, bz, "minecraft:barrel")
# rowboats on shore
def boat(cx, cz, along_x=True):
    y0 = max(h_at(cx, cz), 0) + 1
    prof = [1, 2, 2, 2, 2, 1]
    for i, hw in enumerate(prof):
        for o in range(-hw, hw + 1):
            x, z = (cx + i - 3, cz + o) if along_x else (cx + o, cz + i - 3)
            sb(x, y0, z, "minecraft:oak_planks")
            if abs(o) == hw:
                sb(x, y0 + 1, z, "minecraft:spruce_planks")
    sb(cx - 3, y0 + 1, cz, "minecraft:spruce_planks")
    sb(cx + 3, y0 + 1, cz, "minecraft:spruce_planks")
boat(-64, 436, True)
boat(222, 196, False)

print(f"structures blocks: {len(B)}", flush=True)

# ---------------------------------------------------------------- trees & flora
def leaves_at(x, y, z, name):
    cur = sget(x, y, z)
    if cur is not None and "leaves" not in cur: return
    sb(x, y, z, f"{name}[distance=1,persistent=true]")
def oak_tree(x, z, rng):
    y0 = h_at(x, z) + 1
    th = rng.randint(4, 6)
    for y in range(y0, y0 + th): sb(x, y, z, st_log("minecraft:oak_log"))
    top = y0 + th
    for dy, rr in [(-2, 2), (-1, 2), (0, 1), (1, 1)]:
        y = top + dy
        for dx in range(-rr, rr + 1):
            for dz in range(-rr, rr + 1):
                if dx == 0 and dz == 0 and dy <= 0: continue
                if abs(dx) == rr and abs(dz) == rr and rng.random() < 0.65: continue
                if dx == 0 and dz == 0: continue
                leaves_at(x + dx, y, z + dz, "minecraft:oak_leaves")
    leaves_at(x, top + 2, z, "minecraft:oak_leaves")
def spruce_tree(x, z, rng):
    y0 = h_at(x, z) + 1
    th = rng.randint(7, 10)
    for y in range(y0, y0 + th): sb(x, y, z, st_log("minecraft:spruce_log"))
    top = y0 + th
    for i in range(5):
        y = top - 5 + i
        rr = 2 if i < 2 else (1 if i < 4 else 0)
        if rr == 0:
            leaves_at(x, y + 1, z, "minecraft:spruce_leaves"); continue
        for dx in range(-rr, rr + 1):
            for dz in range(-rr, rr + 1):
                if dx == 0 and dz == 0: continue
                if abs(dx) == rr and abs(dz) == rr and i < 2: continue
                leaves_at(x + dx, y, z + dz, "minecraft:spruce_leaves")
def birch_tree(x, z, rng):
    y0 = h_at(x, z) + 1
    th = rng.randint(5, 7)
    for y in range(y0, y0 + th): sb(x, y, z, st_log("minecraft:birch_log"))
    top = y0 + th
    for dy, rr in [(-2, 2), (-1, 2), (0, 1), (1, 0)]:
        y = top + dy
        span = range(-rr, rr + 1) if rr else [0]
        for dx in span:
            for dz in (span if rr else [0]):
                if dx == 0 and dz == 0 and dy <= 0: continue
                if abs(dx) == rr and abs(dz) == rr and rng.random() < 0.5: continue
                leaves_at(x + dx, y, z + dz, "minecraft:birch_leaves")
    leaves_at(x, top + 2, z, "minecraft:birch_leaves")

ROAD_DIL = set()
for (x, z) in ROAD:
    for dx in (-2, -1, 0, 1, 2):
        for dz in (-2, -1, 0, 1, 2): ROAD_DIL.add((x + dx, z + dz))
tree_pts = set()
placed = 0
for _ in range(42000):
    x = RNG.randint(-HALF + 8, HALF - 8); z = RNG.randint(-HALF + 8, HALF - 8)
    h = h_at(x, z)
    if h < 2 or h > 29: continue
    if (x, z) in ROAD_DIL: continue
    if sget(x, h + 1, z) is not None: continue
    if slope_at(x, z) > 2: continue
    near = False
    for (px, pz, pr, ph) in PADS:
        if math.hypot(x - px, z - pz) < pr + 7: near = True; break
    if near: continue
    if math.hypot(x - LAKE[0], z - LAKE[1]) < 62: continue
    if any((x+dx, z+dz) in tree_pts for dx in (-2,-1,0,1,2) for dz in (-2,-1,0,1,2)): continue
    fr = fbm_forest(x, z)
    lake_near = math.hypot(x - LAKE[0], z - LAKE[1]) < 110
    if fr > 0.58:
        if RNG.random() > 0.62: continue
    elif lake_near:
        if RNG.random() > 0.35: continue
    else:
        if RNG.random() > 0.05: continue
    tree_pts.add((x, z))
    kind = RNG.random()
    if h > 24 or (x < -160 and z < -140 and RNG.random() < 0.7):
        spruce_tree(x, z, RNG)
    elif lake_near and kind < 0.55:
        birch_tree(x, z, RNG)
    elif kind < 0.6:
        oak_tree(x, z, RNG)
    elif kind < 0.85:
        spruce_tree(x, z, RNG)
    else:
        birch_tree(x, z, RNG)
    placed += 1
print(f"trees placed: {placed}", flush=True)
# flowers & tufts
FLOWERS = ["minecraft:poppy", "minecraft:dandelion", "minecraft:oxeye_daisy", "minecraft:cornflower", "minecraft:allium", "minecraft:short_grass"]
for _ in range(9000):
    x = RNG.randint(-HALF + 4, HALF - 4); z = RNG.randint(-HALF + 4, HALF - 4)
    h = h_at(x, z)
    if h < 2 or h > 27: continue
    if (x, z) in ROAD_DIL or sget(x, h + 1, z) is not None: continue
    if slope_at(x, z) > 2: continue
    sb(x, h + 1, z, RNG.choice(FLOWERS))

# ---------------------------------------------------------------- fence/pane/wall connections
FENCE_NAMES = {"minecraft:oak_fence", "minecraft:spruce_fence", "minecraft:dark_oak_fence"}
PANE_NAMES = {"minecraft:glass_pane", "minecraft:white_stained_glass_pane", "minecraft:light_blue_stained_glass_pane",
              "minecraft:red_stained_glass_pane", "minecraft:blue_stained_glass_pane", "minecraft:iron_bars"}
WALL_NAMES = {"minecraft:cobblestone_wall"}
def base_name(st):
    return st.split("[", 1)[0]
def neighbor_connects(st):
    if st is None: return False
    n = base_name(st)
    if n in ("minecraft:air", "minecraft:water", "minecraft:lava"): return False
    if n.endswith("_leaves"): return False
    if n.endswith("_slab") or n.endswith("_stairs"): return False
    if n in ("minecraft:short_grass", "minecraft:tall_grass", "minecraft:poppy", "minecraft:dandelion",
             "minecraft:oxeye_daisy", "minecraft:cornflower", "minecraft:allium", "minecraft:wheat",
             "minecraft:carrots", "minecraft:potatoes", "minecraft:beetroots", "minecraft:lantern",
             "minecraft:campfire", "minecraft:dead_bush"): return False
    return True
def conn_props(x, y, z):
    n = sget(x, y + 1, z)  # not used for sides
    res = {}
    for (dx, dz, key) in [(0,-1,"north"), (1,0,"east"), (0,1,"south"), (-1,0,"west")]:
        res[key] = "true" if neighbor_connects(sget(x + dx, y, z + dz)) else "false"
    return res
for (x, y, z), st in list(B.items()):
    n = base_name(st)
    if n in FENCE_NAMES or n in PANE_NAMES:
        c = conn_props(x, y, z)
        B[(x, y, z)] = f"{n}[east={c['east']},north={c['north']},south={c['south']},waterlogged=false,west={c['west']}]"
    elif n in WALL_NAMES:
        c = conn_props(x, y, z)
        B[(x, y, z)] = f"{n}[east={c['east']},north={c['north']},south={c['south']},up=true,waterlogged=false,west={c['west']}]"
print(f"total structure blocks: {len(B)}", flush=True)

# ---------------------------------------------------------------- preview render
def render_preview(path, ccx=0, ccz=0, half=None, scale=1):
    from PIL import Image
    coltop = {}
    for (x, y, z), st in B.items():
        cur = coltop.get((x, z))
        if cur is None or y > cur[0]: coltop[(x, z)] = (y, st)
    C = {
        "minecraft:water": None, "minecraft:grass_block": (96, 159, 53), "minecraft:sand": (219, 207, 163),
        "minecraft:gravel": (131, 126, 124), "minecraft:dirt": (134, 96, 67), "minecraft:stone": (128, 128, 128),
        "minecraft:snow_block": (242, 250, 250), "minecraft:oak_leaves": (58, 112, 38),
        "minecraft:spruce_leaves": (38, 84, 42), "minecraft:birch_leaves": (112, 150, 66),
        "minecraft:oak_planks": (168, 133, 82), "minecraft:spruce_planks": (112, 84, 52),
        "minecraft:dark_oak_planks": (86, 62, 40), "minecraft:stone_bricks": (122, 122, 122),
        "minecraft:cobblestone": (110, 110, 110), "minecraft:white_terracotta": (212, 198, 178),
        "minecraft:bricks": (150, 92, 78), "minecraft:hay_block": (196, 172, 84),
        "minecraft:red_wool": (160, 60, 50), "minecraft:white_wool": (225, 225, 225),
        "minecraft:blue_wool": (70, 90, 170), "minecraft:green_wool": (80, 130, 70),
        "minecraft:pumpkin": (200, 130, 30), "minecraft:farmland": (150, 110, 62),
        "minecraft:wheat": (212, 192, 84), "minecraft:carrots": (96, 160, 60), "minecraft:potatoes": (150, 170, 80),
        "minecraft:gold_block": (240, 200, 70), "minecraft:coal_block": (30, 30, 30),
        "minecraft:mossy_stone_bricks": (102, 118, 96),
    }
    def color_of(name, x, z):
        if name.endswith("_stairs") or name.endswith("_slab"):
            base = name.rsplit("_", 1)[0]
            if "spruce" in base: return (96, 70, 44)
            if "dark_oak" in base: return (72, 54, 36)
            return (150, 116, 72)
        if name.endswith("_log"): return (104, 82, 50)
        c = C.get(name)
        if c: return c
        if "leaves" in name: return (60, 115, 45)
        if "glass" in name: return (170, 215, 230)
        if "fence" in name: return (140, 108, 64)
        if "lantern" in name: return (235, 190, 100)
        if "door" in name: return (60, 44, 26)
        if "terracotta" in name: return (205, 190, 170)
        return (150, 150, 150)
    if half is None: half = HALF
    SZ = (2 * half + 1) * scale
    img = Image.new("RGB", (SZ, SZ), (24, 52, 128))
    px = img.load()
    for x in range(ccx - half, ccx + half + 1):
        for z in range(ccz - half, ccz + half + 1):
            h = h_at(x, z)
            dhx = h_at(x - 1, z) - h_at(x + 1, z)
            dhz = h_at(x, z - 1) - h_at(x, z + 1)
            shade = clamp(1.0 + (dhx + dhz) * 0.045, 0.62, 1.22)
            shade *= clamp(0.78 + (h + 64) / 300.0, 0.78, 1.12)
            ct = coltop.get((x, z))
            if ct is not None and ct[1] != "minecraft:water":
                c = color_of(base_name(ct[1]), x, z)
            elif h < 0:
                depth = clamp(-h / 7.0, 0, 1)
                c = (int(72 - 48 * depth), int(128 - 68 * depth), int(205 - 80 * depth))
            else:
                c = color_of(TOPS[(x, z)][0], x, z)
            col = tuple(max(0, min(255, int(v * shade))) for v in c)
            for sx in range(scale):
                for sz in range(scale):
                    px[(x - ccx + half) * scale + sx, (z - ccz + half) * scale + sz] = col
    img.save(path)
    print("preview:", path, img.size, flush=True)

render_preview("/tmp/chapter2_preview.png")
render_preview("/tmp/ch2_town.png", 30, 40, half=75, scale=4)
render_preview("/tmp/ch2_castle.png", -190, 150, half=75, scale=4)
render_preview("/tmp/ch2_village1.png", 210, -190, half=60, scale=5)

# ---------------------------------------------------------------- chunk serialization
PLANTS = {"minecraft:short_grass","minecraft:tall_grass","minecraft:poppy","minecraft:dandelion","minecraft:azure_bluet",
          "minecraft:oxeye_daisy","minecraft:cornflower","minecraft:allium","minecraft:red_tulip","minecraft:orange_tulip",
          "minecraft:white_tulip","minecraft:pink_tulip","minecraft:dead_bush","minecraft:wheat","minecraft:carrots",
          "minecraft:potatoes","minecraft:beetroots","minecraft:oak_sapling","minecraft:spruce_sapling","minecraft:birch_sapling",
          "minecraft:fern","minecraft:large_fern","minecraft:pumpkin_stem","minecraft:melon_stem","minecraft:attached_pumpkin_stem",
          "minecraft:attached_melon_stem","minecraft:sweet_berry_bush","minecraft:seagrass","minecraft:tall_seagrass"}
LEAFNAMES = {"minecraft:oak_leaves","minecraft:spruce_leaves","minecraft:birch_leaves","minecraft:dark_oak_leaves",
             "minecraft:jungle_leaves","minecraft:acacia_leaves","minecraft:cherry_leaves","minecraft:pale_oak_leaves",
             "minecraft:mangrove_leaves","minecraft:azalea_leaves","minecraft:flowering_azalea_leaves"}

def name_of(st): return st.split("[", 1)[0]

# group structure blocks by chunk section
chunk_overlay = defaultdict(lambda: defaultdict(list))  # (cx,cz) -> sy -> [(lx,ly,lz,state)]
chunk_coltop = defaultdict(dict)  # (cx,cz) -> (lx,lz) -> [ws,mb,ml,of] structure tops
for (x, y, z), st in B.items():
    wx, wz = x + OX, z + OZ
    cx, cz = wx // 16, wz // 16
    lx, lz = wx - cx * 16, wz - cz * 16
    sy = y // 16
    chunk_overlay[(cx, cz)][sy].append((lx, y - sy * 16, lz, st))
    nm = name_of(st)
    key = (lx, lz)
    cur = chunk_coltop[(cx, cz)].get(key)
    tops = []
    if nm != "minecraft:air" and nm != "minecraft:water": tops.append(0)  # ws index0
    if nm != "minecraft:air" and nm not in PLANTS:
        tops.append(2)  # mb
        if nm not in LEAFNAMES: tops.append(3)  # ml(no leaves)... refined below
        tops.append(1)  # of (placeholder order fixed below)
    # simpler explicit:
    rec = cur if cur is not None else [-999, -999, -999, -999]
    if nm not in ("minecraft:air", "minecraft:water"): rec[0] = max(rec[0], y)
    if nm != "minecraft:air" and nm not in PLANTS:
        rec[1] = max(rec[1], y)
        if nm not in LEAFNAMES: rec[2] = max(rec[2], y)
        rec[3] = max(rec[3], y)
    chunk_coltop[(cx, cz)][key] = rec

state_cache = {}
def parse_state(st):
    r = state_cache.get(st)
    if r is not None: return r
    if "[" in st:
        name, rest = st.split("[", 1)
        props = {}
        for p in rest.rstrip("]").split(","):
            if p:
                k, v = p.split("=", 1); props[k] = v
        r = (name, props)
    else:
        r = (st, None)
    state_cache[st] = r
    return r

def pack_indices(idxs, bits):
    per = 64 // bits
    mask = (1 << bits) - 1
    longs = []
    for s in range(0, 4096, per):
        v = 0
        chunk = idxs[s:s+per]
        for j, val in enumerate(chunk):
            v |= (val & mask) << (j * bits)
        longs.append(v)
    return LongArray(longs)

def build_section(sy, cols, overlay_list):
    """cols: list of (h, top, sub) index lz*16+lx. Returns NbtCompound section."""
    y0 = sy * 16
    names = {"minecraft:air", "minecraft:stone", "minecraft:deepslate", "minecraft:water"}
    hs = []
    for (h, top, sub) in cols:
        hs.append(h)
        if h - 2 < y0 + 16 and h >= y0 - 3:
            names.add(top); names.add(sub)
        if h < 0 and y0 <= 0:
            names.add("minecraft:water")
    if sy == -4: names.add("minecraft:bedrock")
    for (_, _, _, st) in overlay_list: names.add(st)
    palette = sorted(names)
    pidx = {s: i for i, s in enumerate(palette)}
    arr = bytearray(4096)
    # base per ly
    for ly in range(16):
        y = y0 + ly
        base = pidx["minecraft:stone"] if y >= -32 else pidx["minecraft:deepslate"]
        arr[ly * 256:(ly + 1) * 256] = bytes([base]) * 256
    if sy == -4:
        arr[0:256] = bytes([pidx["minecraft:bedrock"]]) * 256
    air_i = pidx["minecraft:air"]; water_i = pidx["minecraft:water"]
    for ci, (h, top, sub) in enumerate(cols):
        lx, lz = ci % 16, ci // 16
        # ly range intersecting this column's bands
        lo = max(0, min(15, (h - 2) - y0)); hi = min(15, h - y0)
        if h - y0 <= 15 and h - y0 >= -3:
            sub_i = pidx[sub]; top_i = pidx[top]
            for ly in range(max(0, (h - 2) - y0), min(15, h - y0) + 1):
                arr[(ly * 16 + lz) * 16 + lx] = top_i if y0 + ly == h else sub_i
            if h < 0:
                for ly in range(max(0, (h + 1) - y0), min(15, 0 - y0) + 1):
                    arr[(ly * 16 + lz) * 16 + lx] = water_i
            for ly in range(max(0, (h + 1) - y0) if h >= 0 else max(0, (1) - y0), 16):
                if y0 + ly > h and not (h < 0 and y0 + ly <= 0):
                    arr[(ly * 16 + lz) * 16 + lx] = air_i
        else:
            # column entirely above or below section
            if y0 > h:
                if h < 0 and y0 <= 0:
                    arr_l0 = max(0, (h + 1) - y0); arr_l1 = min(15, 0 - y0)
                    for ly in range(arr_l0, arr_l1 + 1):
                        arr[(ly * 16 + lz) * 16 + lx] = water_i
                    for ly in range(arr_l1 + 1, 16):
                        arr[(ly * 16 + lz) * 16 + lx] = air_i
                else:
                    pos = (0 * 16 + lz) * 16 + lx
                    arr[pos::256] = bytes([air_i]) * 16
            # below: keep stone base already filled
    for (lx, ly, lz, st) in overlay_list:
        arr[(ly * 16 + lz) * 16 + lx] = pidx[st]
    # palette entries
    pal = NbtList(10)
    for sname in palette:
        nm, props = parse_state(sname)
        e = NbtCompound(); e["Name"] = nm
        if props:
            pc = NbtCompound()
            for k in sorted(props): pc[k] = props[k]
            e["Properties"] = pc
        pal.append(e)
    bs = NbtCompound(); bs["palette"] = pal
    if len(palette) > 1:
        bits = max(4, (len(palette) - 1).bit_length())
        bs["data"] = pack_indices(arr, bits)
    sec = NbtCompound()
    sec["Y"] = Byte(sy)
    sec["block_states"] = bs
    return sec

def heightmap_longs(tops):
    """tops: list[256] of stored values (y+65 or 0)."""
    longs = []
    for s in range(0, 256, 7):
        v = 0
        for j in range(7):
            if s + j < 256:
                v |= (tops[s + j] & 0x1FF) << (j * 9)
        longs.append(v)
    return LongArray(longs)

def full_section(sy, single_name):
    pal = NbtList(10); e = NbtCompound(); e["Name"] = single_name; pal.append(e)
    bs = NbtCompound(); bs["palette"] = pal
    sec = NbtCompound(); sec["Y"] = Byte(sy); sec["block_states"] = bs
    return sec

cx_min = (OX - HALF) // 16; cx_max = (OX + HALF) // 16
cz_min = (OZ - HALF) // 16; cz_max = (OZ + HALF) // 16
os.makedirs("/tmp/ch2region", exist_ok=True)
regions = defaultdict(dict)  # (rx,rz) -> {(cx,cz): bytes}
t0 = time.time()
nch = 0
for cx in range(cx_min, cx_max + 1):
    for cz in range(cz_min, cz_max + 1):
        cols = []
        for lz in range(16):
            for lx in range(16):
                gx = clamp(cx * 16 + lx - OX, -HALF, HALF); gz = clamp(cz * 16 + lz - OZ, -HALF, HALF)
                top, sub = TOPS[(gx, gz)]
                cols.append((h_at(gx, gz), top, sub))
        hs = [c[0] for c in cols]
        hmin, hmax = min(hs), max(hs)
        overlay = chunk_overlay.get((cx, cz), {})
        sections = NbtList(10)
        heights = {"ws": [], "mb": [], "ml": [], "of": []}
        struct_tops = chunk_coltop.get((cx, cz), {})
        for lz in range(16):
            for lx in range(16):
                h = cols[lz * 16 + lx][0]
                terr = {"ws": h, "mb": (0 if h < 0 else h), "ml": (0 if h < 0 else h), "of": h}
                st = struct_tops.get((lx, lz))
                for kk, ii in (("ws",0),("mb",1),("ml",2),("of",3)):
                    v = terr[kk]
                    if st is not None and st[ii] > v: v = st[ii]
                    heights[kk].append(v + 65 if v > -900 else 0)
        forest_c = fbm_forest(cx * 16 + 8 - OX, cz * 16 + 8 - OZ)
        avg_h = sum(hs) / 256.0
        for sy in range(-4, 20):
            y0 = sy * 16
            ov = overlay.get(sy, [])
            sec = None
            if sy == -4 and not ov:
                sec = build_section(sy, cols, [])
            elif y0 + 15 < hmin - 3 and not ov:
                sec = full_section(sy, "minecraft:stone" if y0 + 15 >= -32 else "minecraft:deepslate")
            elif y0 > hmax and y0 > 0 and not ov:
                sec = full_section(sy, "minecraft:air")
            else:
                sec = build_section(sy, cols, ov)
            # biome
            if y0 + 15 <= 0 and avg_h < 0: biome = "minecraft:ocean"
            elif y0 >= 30 and avg_h >= 28: biome = "minecraft:snowy_plains"
            elif forest_c > 0.58 and y0 > 0: biome = "minecraft:forest"
            else: biome = "minecraft:plains"
            bm = NbtCompound(); bm["palette"] = NbtList(8, [biome])
            sec["biomes"] = bm
            sections.append(sec)
        root = NbtCompound()
        root["DataVersion"] = Int(4189)
        root["xPos"] = Int(cx); root["zPos"] = Int(cz); root["yPos"] = Int(-4)
        root["Status"] = "minecraft:full"
        root["sections"] = sections
        hm = NbtCompound()
        hm["WORLD_SURFACE"] = heightmap_longs(heights["ws"])
        hm["MOTION_BLOCKING"] = heightmap_longs(heights["mb"])
        hm["MOTION_BLOCKING_NO_LEAVES"] = heightmap_longs(heights["ml"])
        hm["OCEAN_FLOOR"] = heightmap_longs(heights["of"])
        root["Heightmaps"] = hm
        root["block_entities"] = NbtList(10)
        root["block_ticks"] = NbtList(10)
        root["fluid_ticks"] = NbtList(10)
        st_comp = NbtCompound(); st_comp["starts"] = NbtCompound(); st_comp["References"] = NbtCompound()
        root["structures"] = st_comp
        root["PostProcessing"] = NbtList(10)
        root["isLightOn"] = Byte(0)
        root["InhabitedTime"] = Long(0)
        root["LastUpdate"] = Long(0)
        raw = nbt_write(root)
        comp = zlib.compress(raw, 9)
        regions[(cx // 32, cz // 32)][(cx, cz)] = (struct.pack(">i", len(comp) + 1) + b"\x02" + comp)
        nch += 1
    if cx % 8 == 0:
        print(f"chunk col {cx}: {time.time()-t0:.0f}s", flush=True)
print(f"chunks built: {nch} in {time.time()-t0:.0f}s", flush=True)

ts = int(time.time()) & 0xFFFFFFFF
for (rx, rz), chmap in regions.items():
    locs = bytearray(4096); tss = bytearray(4096)
    body = bytearray()
    # sectors start after 2 header sectors
    sector = 2
    entries = []
    for (cx, cz), payload in sorted(chmap.items()):
        entries.append((cx, cz, payload))
    payloads = []
    for (cx, cz, payload) in entries:
        nsec = (len(payload) + 4095) // 4096
        entries_idx = ((cx & 31) + (cz & 31) * 32)
        locs[entries_idx*4:entries_idx*4+3] = sector.to_bytes(3, "big")
        locs[entries_idx*4+3] = nsec
        tss[entries_idx*4:entries_idx*4+4] = struct.pack(">I", ts)
        payloads.append(payload + b"\x00" * (nsec * 4096 - len(payload)))
        sector += nsec
    data = bytes(locs) + bytes(tss) + b"".join(payloads)
    path = f"/tmp/ch2region/r.{rx}.{rz}.mca"
    open(path, "wb").write(data)
    print(path, len(data) // 1024 // 1024, "MB", flush=True)
print("DONE")
