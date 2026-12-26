#!/usr/bin/env python3
"""Проверка хоррор-датапака: JSON парсится, все ссылки function horror:... существуют."""
import json
import os
import re
import sys

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "horror-pennywise")
FN = os.path.join(ROOT, "data", "horror", "function")
errors = []

for dirpath, _, files in os.walk(ROOT):
    for f in files:
        if f.endswith((".json", ".mcmeta")):
            p = os.path.join(dirpath, f)
            try:
                json.load(open(p, encoding="utf-8"))
            except Exception as e:  # noqa
                errors.append(f"bitoy JSON {p}: {e}")

for dirpath, _, files in os.walk(FN):
    for f in files:
        if f.endswith(".mcfunction"):
            p = os.path.join(dirpath, f)
            text = open(p, encoding="utf-8").read()
            for m in re.finditer(r"function horror:([a-z0-9_/]+)", text):
                if not os.path.isfile(os.path.join(FN, m.group(1) + ".mcfunction")):
                    errors.append(f"{p}: нет функции horror:{m.group(1)}")

for tag in ("load", "tick"):
    p = os.path.join(ROOT, "data/minecraft/tags/function", tag + ".json")
    for v in json.load(open(p, encoding="utf-8"))["values"]:
        if not os.path.isfile(os.path.join(FN, v.replace("horror:", "") + ".mcfunction")):
            errors.append(f"tag {tag}: нет {v}")

# ключевые маркеры строительства должны существовать в функциях постройки
all_text = ""
for dirpath, _, files in os.walk(FN):
    for f in files:
        if f.endswith(".mcfunction"):
            all_text += open(os.path.join(dirpath, f), encoding="utf-8").read()
for tag in ["horror_origin", "horror_penny", "hkey", "hdoor", "hb1", "hb5", "hhide", "hden1", "hden2", "hden3", "hcircus", "hwin"]:
    if tag not in all_text:
        errors.append(f"маркер {tag} нигде не упоминается")

if errors:
    print("ОШИБКИ:")
    for e in errors:
        print(" -", e)
    sys.exit(1)
print(f"OK: хоррор-датапак валиден, файлов функций: "
      f"{sum(len(fs) for _,_,fs in os.walk(FN))}")
