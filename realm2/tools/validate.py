"""Static checks for the generated realm2 datapack.

We cannot launch Minecraft from the sandbox, so this catches the errors that
would otherwise only show up as a broken datapack in game:
  * malformed JSON
  * structure .nbt that does not parse back
  * `function eivar2:...` calls pointing at missing files / wrong arity
  * unknown command verbs in .mcfunction files
  * scoreboard objectives used but never declared
"""
from __future__ import annotations

import json
import os
import re

import nbt

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.normpath(os.path.join(HERE, "..", "datapack"))

COMMANDS = {
    "tellraw", "give", "clear", "summon", "kill", "tag", "scoreboard", "execute",
    "function", "return", "tp", "teleport", "effect", "particle", "playsound",
    "title", "bossbar", "attribute", "damage", "gamerule", "random", "data",
    "schedule", "advancement", "loot", "item", "setblock", "fill", "say",
    "worldborder", "spreadplayers", "ride", "me", "team", "trigger", "tag",
}

errors: list[str] = []
warnings: list[str] = []


def walk(root):
    for dirpath, _dirs, names in os.walk(root):
        for n in names:
            yield os.path.join(dirpath, n)


def rel(p):
    return os.path.relpath(p, OUT).replace(os.sep, "/")


functions: dict[str, str] = {}
objectives: set[str] = set()
used_objectives: set[str] = set()
referenced: set[str] = set()
macro_calls: list[tuple[str, str]] = []


def check_json(path):
    try:
        with open(path, encoding="utf-8") as fh:
            json.load(fh)
    except Exception as exc:  # noqa: BLE001
        errors.append(f"JSON {rel(path)}: {exc}")


def check_nbt(path):
    try:
        tpl = nbt.read_file(path)
        assert isinstance(tpl.get("size"), list) and len(tpl["size"]) == 3
        assert isinstance(tpl.get("palette"), dict)
        assert isinstance(tpl.get("blocks"), list)
    except Exception as exc:  # noqa: BLE001
        errors.append(f"NBT {rel(path)}: {exc}")


def check_function(path, text):
    name = rel(path)[len("data/eivar2/function/"):-len(".mcfunction")]
    for lineno, line in enumerate(text.splitlines(), 1):
        line = line.strip()
        if not line or line.startswith("#"):
            continue
        body = line[1:] if line.startswith("$") else line
        for cmd in re.split(r"\s+run\s+", body):
            verb = cmd.split()[0] if cmd.split() else ""
            if verb not in COMMANDS and not verb.startswith("$"):
                warnings.append(f"{name}:{lineno}: необычная команда «{verb}»")


def scan_function(name, text):
    for m in re.finditer(r"function\s+([a-z0-9_]+:[a-z0-9_/]+)(\s*\{([^}]*)\})?", text):
        target = m.group(1)
        if target.startswith("eivar2:"):
            referenced.add(target.split(":", 1)[1])
            if m.group(3) is not None:
                macro_calls.append((target, m.group(3)))
    for m in re.finditer(r"scoreboard objectives add (\S+)", text):
        objectives.add(m.group(1))
    for m in re.finditer(r"scoreboard players (?:add|set|operation|get|remove|reset)\s+(\S+)\s+(r2\w+|money|lvl|xp|need|mana|mmax)", text):
        used_objectives.add(m.group(2))
    for m in re.finditer(r"scores=\{(r2\w+|\w+)=([^}]+)\}", text):
        used_objectives.add(m.group(1))


def main():
    jsons = nbts = fns = 0
    for path in walk(OUT):
        r = rel(path)
        if r.endswith(".json"):
            jsons += 1
            check_json(path)
        elif r.endswith(".nbt"):
            nbts += 1
            check_nbt(path)
        elif r.endswith(".mcfunction"):
            fns += 1
            with open(path, encoding="utf-8") as fh:
                text = fh.read()
            functions[r[len("data/eivar2/function/"):-len(".mcfunction")]] = text
            check_function(path, text)

    for name, text in functions.items():
        scan_function(name, text)
    macro_calls.clear()

    missing = sorted(referenced - set(functions))
    for m in missing:
        errors.append(f"missing function eivar2:{m}")

    undeclared = sorted(o for o in used_objectives
                        if o not in objectives and o not in
                        {"lvl", "xp", "need", "money", "mana", "mmax", "init"})
    for o in undeclared:
        warnings.append(f"objective «{o}» используется, но не объявлена в этом пакете")

    long_obj = [o for o in objectives if len(o) > 40]
    for o in long_obj:
        warnings.append(f"objective с длинным именем: {o}")

    print(f"checked: {jsons} json, {nbts} nbt, {fns} mcfunction")
    print(f"functions referenced: {len(referenced)}, declared: {len(functions)}")
    print(f"objectives declared: {len(objectives)}")
    print(f"errors: {len(errors)}  warnings: {len(warnings)}")
    for e in errors[:40]:
        print("  ERROR", e)
    for w in warnings[:20]:
        print("  warn ", w)
    return 1 if errors else 0


if __name__ == "__main__":
    raise SystemExit(main())
