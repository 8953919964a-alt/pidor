#!/usr/bin/env python3
"""Заточка с сохранением редкости и метки.
Перегенерирует обработчики sharp/bsharp в sharp2/bsharp2: на каждую модель оружия x плюс x редкость x метку.
Диспетчер: sharp/try -> sharp2/d_<модель>_p<плюс> (по rar+mk в custom_data) -> обработчик; фолбэк — старый обработчик.
Для Баронессы обработчиков не было — синтезируются клонированием аркховских с пересчётом статов.
"""
import glob, os, re, sys

W = "datapacks/eivar/data/eivar/function"
RAR = {0: (1.0, "Обычное", "gray", ""), 1: (1.0, "Обычная", "green", ""),
       2: (1.1, "Редкая", "aqua", " [Редкое]"), 3: (1.2, "Эпическая", "light_purple", " [Эпическое]"),
       4: (1.3, "Легендарная", "gold", " [Легендарное]")}
MK = {0: (1.0, 1.0, 1.0, ""), 1: (1.15, 1.20, 0.80, " ✦ Метка убийцы"),
      2: (0.85, 0.90, 1.20, " ✦ Метка вампиризма"), 3: (1.15, 1.15, 0.80, " ✦ Метка победителя")}
RE_LORE_DMG = re.compile(r'(\{"text":"(?:Урон|Сила|Урон заряда): ","color":"gray","italic":false\},\{"text":")([\d.]+)(")')
RE_AMOUNT = re.compile(r'amount:([\d.]+)')
RE_POWER = re.compile(r'"minecraft:power":(\d+)')
RE_CRIT_LORE = re.compile(r'(\{"text":"Крит: ","color":"gray","italic":false\},\{"text":")(\d+)(%","color":"yellow")')
RE_VAMP_LORE = re.compile(r'(\{"text":"Вампиризм: ","color":"gray","italic":false\},\{"text":")(\d+)(%","color":"red")')
RE_CRIT_CD = re.compile(r'crit:(\d+)')
RE_VAMP_CD = re.compile(r'vamp:(\d+)')
RE_NAME = re.compile(r"(custom_name='\{\"text\":\")([^\"]+)(\",\"color\")")
RE_LORE_FIRST = re.compile(r"(lore=\['\{\"text\":\")([^\"]*?)(\.[^\"]*| · [^\"]*)?(\",\"color\":\")([a-z_]+)(\")")
RE_PLUS_CD = re.compile(r'plus:(\d+)')
RE_PLUS_NAME = re.compile(r' \+\d+$')


def fmt_amount(v):
    s = f"{v:.2f}".rstrip("0")
    return s + "0" if s.endswith(".") else s


def _scale_damage(item, mk_dmg, rar_dmg, crit_add_fn=None):
    """Применяет множители урона (метка x редкость) к amount/power/lore. Возвращает (item, lore_dmg_new)."""
    ma = RE_AMOUNT.search(item)
    new_lore = None
    if ma:
        new_amt = float(ma.group(1)) * mk_dmg * rar_dmg
        item = RE_AMOUNT.sub("amount:" + fmt_amount(new_amt), item, count=1)
        new_lore = max(1, round(new_amt * 10))
    mp = RE_POWER.search(item)
    if mp:
        new_lore = max(1, round(int(mp.group(1)) * mk_dmg * rar_dmg))
        item = RE_POWER.sub('"minecraft:power":' + str(new_lore), item, count=1)
    m = RE_LORE_DMG.search(item)
    assert m, item[:140]
    if new_lore is None:
        new_lore = max(1, round(float(m.group(2)) * mk_dmg * rar_dmg))
    item = RE_LORE_DMG.sub(lambda mm: mm.group(1) + str(new_lore) + mm.group(3), item, count=1)
    return item


def _set_crit_vamp(item, mk_crit, mk_vamp, crit_delta, vamp_delta):
    mcr = RE_CRIT_LORE.search(item)
    assert mcr, item[:140]
    new_crit = round(int(mcr.group(2)) * mk_crit) + crit_delta
    item = RE_CRIT_LORE.sub(lambda mm: mm.group(1) + str(new_crit) + mm.group(3), item, count=1)
    item, n = RE_CRIT_CD.subn(f"crit:{new_crit}", item, count=1)
    assert n == 1
    mv = RE_VAMP_LORE.search(item)
    assert mv, item[:140]
    new_vamp = round(int(mv.group(2)) * mk_vamp) + vamp_delta
    item = RE_VAMP_LORE.sub(lambda mm: mm.group(1) + str(new_vamp) + mm.group(3), item, count=1)
    item, n = RE_VAMP_CD.subn(f"vamp:{new_vamp}", item, count=1)
    assert n == 1
    return item


def transform_item(item, rar, mk):
    rar_dmg, word, color, rar_suffix = RAR[rar]
    mk_dmg, mk_crit, mk_vamp, mk_suffix = MK[mk]
    item = _scale_damage(item, mk_dmg, rar_dmg)
    item = _set_crit_vamp(item, mk_crit, mk_vamp, rar, rar)
    if rar in (1, 2, 3):
        ml = RE_LORE_FIRST.search(item)
        assert ml, item[:140]
        item = RE_LORE_FIRST.sub(lambda mm: mm.group(1) + word + mm.group(3) + mm.group(4) + color + mm.group(6), item, count=1)
    mn = RE_NAME.search(item)
    assert mn, item[:140]
    base_name = RE_PLUS_NAME.sub("", mn.group(2))
    mp = RE_PLUS_CD.search(item)
    tplus = int(mp.group(1)) if mp else 0
    new_name = base_name + mk_suffix + rar_suffix + (f" +{tplus}" if tplus > 0 else "")
    item = RE_NAME.sub(lambda mm: mm.group(1) + new_name + mm.group(3), item, count=1)
    assert "custom_data={" in item
    item = item.replace("custom_data={", f"custom_data={{rar:{rar},mk:{mk},", 1)
    return item


BARONESS_NAME = {1: ("Разрыватель Бездны", "Клинок Кровавой Баронессы"), 2: ("Лук Пустоты", "Лук Кровавой Баронессы"), 3: ("Глас Аркха", "Посох Кровавой Баронессы")}
BARONESS_RATIO = {1: 265 / 255, 2: 12 / 11, 3: 430 / 300}


def clone_baroness_item(item, wpn):
    old, new = BARONESS_NAME[wpn]
    assert old in item, item[:140]
    item = item.replace(old, new)
    item = _scale_damage(item, BARONESS_RATIO[wpn], 1.0)
    item = _set_crit_vamp(item, 1.0, 1.0, 0, 5)   # крит тот же (30), вамп 13 -> 18
    assert "var:15" in item
    item = item.replace("var:15", "var:30")
    return item


def transform_line(line, rar, mk, baroness_wpn=None):
    if "run item replace" not in line or "custom_name" not in line:
        return line
    i = line.index(" with ") + len(" with ")
    head, item = line[:i], line[i:]
    if baroness_wpn:
        return head + clone_baroness_item(item, baroness_wpn)
    return head + transform_item(item, rar, mk)


def gen_kind(kind):
    src_dir = f"{W}/{kind}"
    out_dir = f"{W}/{kind}2"
    os.makedirs(out_dir, exist_ok=True)
    files = {}
    for f in glob.glob(f"{src_dir}/*.mcfunction"):
        n = os.path.basename(f)[:-len(".mcfunction")]
        if n == "try":
            continue
        m = re.match(r"^(.*)p(\d+)$", n)
        assert m, n
        files.setdefault(m.group(1), {})[int(m.group(2))] = open(f).read().splitlines()
    # синтез оригиналов Баронессы из аркховских
    for wpn in (1, 2, 3):
        model = f"u_baroness_{wpn}"
        src_model = f"u_arkh_{wpn}"
        assert src_model in files, src_model
        files[model] = {}
        for p, lines in files[src_model].items():
            files[model][p] = [transform_line(l, 4, 0, baroness_wpn=wpn) for l in lines]
    total = 0
    for model, by_plus in files.items():
        combos = [(r, m) for r in ([4] if model.startswith("u_") else [0, 1, 2, 3]) for m in (0, 1, 2, 3)]  # обработчики держат все комбинации (легаси-предметы); дроп запрещённые не выдаёт
        for p, lines in by_plus.items():
            out_lines = []
            for rar, mk in combos:
                    vlines = [transform_line(l, rar, mk) for l in lines]
                    out_lines.append(f"execute store success score #vm tmp if items entity @s weapon.mainhand *[custom_data~{{rar:{rar},mk:{mk}}}]")
                    for vl in vlines:
                        if vl.strip() == "" or vl.lstrip().startswith("#"):
                            out_lines.append(vl)
                        else:
                            out_lines.append(f"execute if score #vm tmp matches 1 run {vl}")
            guard = "execute " + " ".join(f"unless items entity @s weapon.mainhand *[custom_data~{{mk:{m}}}]" for m in (0, 1, 2, 3)) + f" if items entity @s weapon.mainhand *[custom_data~{{plus:{p}}}]"
            if model.startswith("u_baroness"):
                fb = guard + ' run tellraw @s ["",{"text":"✖ Ошибка заточки: заточка недоступна для этого оружия","color":"red","italic":false}]'
            else:
                fb = guard + f" run return run function eivar:{kind}/{model}p{p}"
            out_lines.append(fb)
            open(f"{out_dir}/{model}_p{p}.mcfunction", "w").write("\n".join(out_lines) + "\n")
            total += 1
    # трансформация try: вызовы моделей -> диспетчеры стадии 2; + строки Баронессы перед аркховскими
    try_lines = open(f"{src_dir}/try.mcfunction").read().splitlines()
    pat = re.compile(rf"function eivar:{kind}/([a-z0-9_]+)p(\d+)")
    out_lines = []
    inserted = False
    for l in try_lines:
        if not inserted and "function eivar:" + kind + "2/u_arkh_1_p0" in pat.sub(rf"function eivar:{kind}2/\1_p\2", l):
            for wpn in (1, 2, 3):
                for p in range(10):
                    out_lines.append(f"execute if items entity @s weapon.mainhand *[custom_data~{{wpn:{wpn},tier:5,plus:{p},var:30}}] run return run function eivar:{kind}2/u_baroness_{wpn}_p{p}")
            inserted = True
        out_lines.append(pat.sub(rf"function eivar:{kind}2/\1_p\2", l))
    assert inserted, kind
    open(f"{src_dir}/try.mcfunction", "w").write("\n".join(out_lines) + "\n")
    print(kind, "models:", len(files), "files generated:", total)


def main():
    for kind in ("sharp", "bsharp"):
        gen_kind(kind)


if __name__ == "__main__":
    main()
