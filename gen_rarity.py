#!/usr/bin/env python3
"""Редкость оружия: пересобирает drop/t1-t5 (plain/common/rare/epic по #rrv) и drop/u_* + inline Аркха (legendary).
Оригиналы берутся из /tmp/drop_orig (снапшот до редкости); если снапшота нет — из текущих файлов,
но файлы с уже применённой редкостью (#rrv / rar:) пропускаются с ошибкой, чтобы не масштабировать дважды.
"""
import os, re, glob, sys

DROP = "datapacks/eivar/data/eivar/function/drop"
SNAP = "/tmp/drop_orig"

# редкость: id -> (dmg, crit, vamp, слово в лоре, цвет лора, суффикс имени)
# (множитель урона, плоский бонус крита, плоский бонус вампиризма, слово в лоре, цвет, суффикс имени)
RAR = {
    0: (1.00, 0, 0, "Обычное", "gray", ""),
    1: (1.00, 1, 1, "Обычная", "green", ""),
    2: (1.10, 2, 2, "Редкая", "aqua", " [Редкое]"),
    3: (1.20, 3, 3, "Эпическая", "light_purple", " [Эпическое]"),
    4: (1.30, 4, 4, "Легендарная", "gold", " [Легендарное]"),
}
RE_LORE_DMG = re.compile(r'(\{"text":"(?:Урон|Сила|Урон заряда): ","color":"gray","italic":false\},\{"text":")([\d.]+)(")')
RE_AMOUNT = re.compile(r'amount:([\d.]+)')
RE_POWER = re.compile(r'"minecraft:power":(\d+)')
RE_CRIT_LORE = re.compile(r'(\{"text":"Крит: ","color":"gray","italic":false\},\{"text":")(\d+)(%","color":"yellow")')
RE_VAMP_LORE = re.compile(r'(\{"text":"Вампиризм: ","color":"gray","italic":false\},\{"text":")(\d+)(%","color":"red")')
RE_CRIT_CD = re.compile(r'crit:(\d+)')
RE_VAMP_CD = re.compile(r'vamp:(\d+)')
RE_NAME = re.compile(r"(custom_name='\{\"text\":\")([^\"]+)(\",\"color\")")
RE_LORE_FIRST = re.compile(r"(lore=\['\{\"text\":\")([^\"]*?)(\.[^\"]*| · [^\"]*)?(\",\"color\":\")([a-z_]+)(\")")


def fmt_amount(v):
    s = f"{v:.2f}".rstrip("0")
    if s.endswith("."):
        s += "0"
    return s


def scale_line(line, rid, mk=0):
    md, cf, vf, word, color, suffix = RAR[rid]
    # amount модификатора (мечи/секиры) — первичен, лор-урон считаем от него
    ma = RE_AMOUNT.search(line)
    new_lore = None
    if ma:
        new_amt = float(ma.group(1)) * md
        line = RE_AMOUNT.sub("amount:" + fmt_amount(new_amt), line, count=1)
        new_lore = max(1, round(new_amt * 10))
    # лук: enchant power
    mp = RE_POWER.search(line)
    if mp:
        new_lore = max(1, round(int(mp.group(1)) * md))
        line = RE_POWER.sub('"minecraft:power":' + str(new_lore), line, count=1)
    # лор-урон (у посохов — единственное поле урона)
    m = RE_LORE_DMG.search(line)
    assert m, line[:120]
    if new_lore is None:
        new_lore = max(1, round(float(m.group(2)) * md))
    line = RE_LORE_DMG.sub(lambda mm: mm.group(1) + str(new_lore) + mm.group(3), line, count=1)
    # крит
    mcr = RE_CRIT_LORE.search(line)
    assert mcr, line[:140]
    if mcr:
        new_crit = int(mcr.group(2)) + cf
        line = RE_CRIT_LORE.sub(lambda mm: mm.group(1) + str(new_crit) + mm.group(3), line, count=1)
        line, n = RE_CRIT_CD.subn(f"crit:{new_crit}", line, count=1)
        assert n == 1
    # вампиризм
    mv2 = RE_VAMP_LORE.search(line)
    assert mv2, line[:140]
    if mv2:
        new_vamp = int(mv2.group(2)) + vf
        line = RE_VAMP_LORE.sub(lambda mm: mm.group(1) + str(new_vamp) + mm.group(3), line, count=1)
        line, n = RE_VAMP_CD.subn(f"vamp:{new_vamp}", line, count=1)
        assert n == 1
    # первая строка лора: слово редкости + цвет (у мификов уже «Легендарное» — не трогаем)
    if rid != 4:
        ml = RE_LORE_FIRST.search(line)
        assert ml, line[:160]
        line = RE_LORE_FIRST.sub(lambda mm: mm.group(1) + word + mm.group(4) + color + mm.group(6), line, count=1)
    # суффикс в название
    if suffix:
        mn = RE_NAME.search(line)
        assert mn, line[:120]
        if "[Легендарное]" not in mn.group(2) and "[Эпическое]" not in mn.group(2) and "[Редкое]" not in mn.group(2):
            line = RE_NAME.sub(lambda mm: mm.group(1) + mm.group(2) + suffix + mm.group(3), line, count=1)
    # rar в custom_data
    assert "custom_data={" in line
    line = line.replace("custom_data={", f"custom_data={{rar:{rid},mk:{mk},", 1)
    return line


def load_orig(path):
    snap = os.path.join(SNAP, os.path.basename(path))
    if os.path.exists(snap):
        return open(snap).read().splitlines()
    lines = open(path).read().splitlines()
    if any("#rrv" in l or "rar:" in l for l in lines):
        sys.exit(f"ОШИБКА: {path} уже с редкостью, а снапшота в {SNAP} нет — не масштабирую дважды")
    return lines


ROLL_BLOCK = [
    "execute store result score #rr tmp run random value 1..1000",
    "scoreboard players set #rrv tmp 0",
    "execute if score #rmode tmp matches 1 if score #rr tmp matches ..100 run scoreboard players set #rrv tmp 3",
    "execute if score #rrv tmp matches 0 if score #rr tmp matches 101..200 run scoreboard players set #rrv tmp 1",
    "execute if score #rrv tmp matches 0 if score #rr tmp matches 201..230 run scoreboard players set #rrv tmp 2",
    "scoreboard players set #mkv tmp 0",
    "execute if score #mk tmp matches 1 if score #rrv tmp matches 1.. run scoreboard players operation #mkv tmp = #mk2 tmp",
    'execute if score #rrv tmp matches 3 run tellraw @s {"text":"✦ Эпическое оружие! Характеристики усилены.","color":"light_purple","italic":false,"bold":true}',
]


def gen_t(path):
    lines = load_orig(path)
    out, gi, made = [], 0, 0
    for l in lines:
        if "run give" in l:
            i = l.index(" run give")
            prefix, rest = l[:i], l[i:]
            if "custom_data={wpn:" not in l:
                out.append(l)  # броня в t-файлах — без редкости, как была
                continue
            gi += 1
            mk = 0
            if "#mk2 tmp matches 1" in prefix: mk = 1
            elif "#mk2 tmp matches 2" in prefix: mk = 2
            elif "#mk2 tmp matches 3" in prefix: mk = 3
            # #mkv: 0 = без метки (в т.ч. фолбэк, когда метка выпала, но редкость обычная — иначе слот оружия давал ничего), иначе номер метки
            pfx = prefix.replace("#mk tmp matches 2", "#mkv tmp matches 0")
            pfx = re.sub(r"#mk tmp matches 1 if score #mk2 tmp matches (\d)", r"#mkv tmp matches \1", pfx)
            for rid in (0, 1, 2, 3):
                if rid == 0 and mk > 0:
                    continue  # у базовой редкости меток нет: строку даёт только безметочный оригинал
                out.append(pfx + f" if score #rrv tmp matches {rid}" + scale_line(rest, rid, mk))
                made += 1
        else:
            out.append(l)
            if l.startswith("execute store result score #mk2"):
                out.extend(ROLL_BLOCK)
    assert gi >= 30, (path, gi)
    open(path, "w").write("\n".join(out) + "\n")
    print("t-file:", path, "give-строк было:", gi, "стало:", made)


def gen_u(path):
    lines = load_orig(path)
    out, n = [], 0
    for l in lines:
        if "run give" in l and "custom_data={wpn:" in l:
            if "#mk2 tmp matches" in l:
                continue  # легендарное/мифическое оружие — всегда без меток
            out.append(scale_line(l, 4, 0))
            n += 1
        else:
            out.append(l)
    assert n == 3, (path, n)
    open(path, "w").write("\n".join(out) + "\n")
    print("u-file:", path, "легендарных строк:", n)


def main():
    for t in range(1, 6):
        gen_t(f"{DROP}/t{t}.mcfunction")
    for p in sorted(glob.glob(f"{DROP}/u_*.mcfunction")):
        gen_u(p)
    # inline оружие Аркха в boss/arkh/dead
    path = "datapacks/eivar/data/eivar/function/boss/arkh/dead.mcfunction"
    src = os.path.join(SNAP, "arkh_dead.mcfunction")
    lines = open(src).read().splitlines() if os.path.exists(src) else open(path).read().splitlines()
    out, n = [], 0
    for l in lines:
        if "run give" in l and "custom_data={wpn:" in l:
            if "#mk2 tmp matches" in l:
                continue  # легендарное оружие Аркха — всегда без меток
            out.append(scale_line(l, 4, 0))
            n += 1
        else:
            out.append(l)
    assert n == 3, n
    open(path, "w").write("\n".join(out) + "\n")
    print("arkh inline legendary:", n)


if __name__ == "__main__":
    main()
