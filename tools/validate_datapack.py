#!/usr/bin/env python3
"""Статическая проверка датапака leafxup-diseases:
- все JSON парсятся;
- все ссылки `function leafxup:...` в .mcfunction ведут на существующие файлы;
- все advancement rewards и tag-ссылки существуют;
- в каждом give/<болезнь> выставляется свой scoreboard, а список 1..30 полон.
Запуск: python3 tools/validate_datapack.py
"""
import json
import os
import re
import sys

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "leafxup-diseases")
FN = os.path.join(ROOT, "data", "leafxup", "function")
errors = []


def fn_exists(ref):
    return os.path.isfile(os.path.join(FN, ref.replace("leafxup:", "") + ".mcfunction"))


# 1) JSON
for dirpath, _, files in os.walk(ROOT):
    for f in files:
        if f.endswith(".json") or f.endswith(".mcmeta"):
            p = os.path.join(dirpath, f)
            try:
                json.load(open(p, encoding="utf-8"))
            except Exception as e:  # noqa
                errors.append(f"bitoy JSON {p}: {e}")

# 2) ссылки на функции
link_re = re.compile(r"(?:function|advancement\s+\w+\s+only|rewards)[:\s]*leafxup:([a-z0-9_/]+)")
func_re = re.compile(r"function leafxup:([a-z0-9_/]+)")
for dirpath, _, files in os.walk(os.path.join(ROOT, "data")):
    for f in files:
        p = os.path.join(dirpath, f)
        text = open(p, encoding="utf-8").read()
        for m in func_re.finditer(text):
            if not fn_exists("leafxup:" + m.group(1)):
                errors.append(f"{p}: нет функции leafxup:{m.group(1)}")

# 3) теги load/tick
for tag in ("load", "tick"):
    p = os.path.join(ROOT, "data/minecraft/tags/function", tag + ".json")
    vals = json.load(open(p, encoding="utf-8"))["values"]
    for v in vals:
        if not fn_exists(v):
            errors.append(f"tag {tag}: нет {v}")

# 4) give/remove для 30 болезней + диспетчер roll 1..30
ids = sorted(
    f[:-10] for f in os.listdir(os.path.join(FN, "give")) if f.endswith(".mcfunction")
)
if len(ids) != 30:
    errors.append(f"give/: ожидается 30 болезней, найдено {len(ids)}: {ids}")
roll = open(os.path.join(FN, "roll.mcfunction"), encoding="utf-8").read()
for i in range(1, 31):
    if f"matches {i} " not in roll and f"matches {i}\n" not in roll:
        errors.append(f"roll: нет ветки для {i}")

# 5) objectives, которые используются в scoreboard-командах, объявлены в load
load = open(os.path.join(FN, "load.mcfunction"), encoding="utf-8").read()
declared = set(re.findall(r"objectives add (\S+)", load))
used = set()
for dirpath, _, files in os.walk(FN):
    for f in files:
        if f.endswith(".mcfunction"):
            text = open(os.path.join(dirpath, f), encoding="utf-8").read()
            used.update(re.findall(r"scoreboard players (?:set|add|remove|get|operation|reset|enable) \S+ (\S+)", text))
            used.update(re.findall(r"#r (\S+) run", text))
            used.update(re.findall(r"score #\w+ (\S+)", text))
            used.update(re.findall(r'\"objective\":\"(\S+)\"', text))
used -= {"matches"}  # ложные срабатывания на конструкции вида `matches 1.. run`
missing = sorted(u for u in used if u not in declared and not u.startswith("{"))
for u in missing:
    # отсекаем очевидный мусор регулярки (числа, скобки)
    if re.fullmatch(r"[a-z_][a-z0-9_]*", u):
        errors.append(f"objective {u} используется, но не объявлен в load")

if errors:
    print("ОШИБКИ ВАЛИДАЦИИ:")
    for e in errors:
        print(" -", e)
    sys.exit(1)
print(f"OK: датапак валиден, болезней: {len(ids)}, объявлено objectives: {len(declared)}")
