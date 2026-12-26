#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Сборка готового мира «Leafxup Diseases» из датапака leafxup-diseases/.

Берёт существующий level.dat (1.21.4, из мира пользователя) как каркас
с правильными типами NBT, превращает его в обычное выживание:
сид 20261017, обычная генерация мира, GameType=0, включён только
наш датапак. Регионы (terrain) НЕ кладутся в архив — игра сгенерирует
мир при первом запуске по этому level.dat.

Запуск:
  python3 tools/build_world.py --template /path/to/level.dat
Выход: Leafxup_Diseases_World.zip и leafxup_diseases_datapack.zip в корне репозитория.
"""
import argparse
import os
import shutil
import struct
import zipfile
import zlib

import nbtlib
from nbtlib import Byte, Compound, Double, Float, Int, List, Long, String

SEED = 20261017
WORLD_NAME = "Leafxup Diseases — МОД НА ЗАБОЛЕВАНИЯ..."
HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.dirname(HERE)
DATAPACK = os.path.join(REPO, "leafxup-diseases")
STAGE = os.path.join(REPO, ".world_stage")


def set_like(compound, key, value):
    """Присваивает значение с тем же типом NBT, что уже лежит в ключе (если есть)."""
    if key in compound:
        compound[key] = type(compound[key])(value)
    else:
        compound[key] = value


def make_icon(path):
    """Простая иконка мира 64x64 без PIL: тёмный фон, красный крест-гриб."""
    W = H = 64
    px = []
    for y in range(H):
        row = bytearray()
        for x in range(W):
            r, g, b = 0x1B, 0x1B, 0x24
            # красный «колпак» гриба сверху
            if 14 <= x <= 49 and 12 <= y <= 30 and abs((x - 32)) * 1.4 + (30 - y) < 34:
                r, g, b = 0xC0, 0x28, 0x28
            # белые точки
            if (x, y) in [(22, 18), (36, 22), (30, 15), (42, 17)]:
                r, g, b = 0xFF, 0xFF, 0xFF
            # ножка
            if 27 <= x <= 36 and 30 <= y <= 48:
                r, g, b = 0xE8, 0xD8, 0xB0
            row += bytes((r, g, b))
        px.append(b"\x00" + bytes(row))
    raw = b"".join(px)

    def chunk(tag, data):
        c = struct.pack(">I", len(data)) + tag + data
        return c + struct.pack(">I", zlib.crc32(tag + data) & 0xFFFFFFFF)

    png = (b"\x89PNG\r\n\x1a\n"
           + chunk(b"IHDR", struct.pack(">IIBBBBB", W, H, 8, 2, 0, 0, 0))
           + chunk(b"IDAT", zlib.compress(raw))
           + chunk(b"IEND", b""))
    with open(path, "wb") as f:
        f.write(png)


def mutate(path_in, path_out):
    f = nbtlib.load(path_in)
    d = f["Data"]
    d["LevelName"] = String(WORLD_NAME)
    set_like(d, "GameType", 0)
    set_like(d, "Difficulty", 2)
    set_like(d, "DifficultyLocked", 0)
    set_like(d, "allowCommands", 1)
    set_like(d, "hardcore", 0)
    set_like(d, "Time", 0)
    set_like(d, "DayTime", 0)
    set_like(d, "SpawnX", 0)
    set_like(d, "SpawnY", 69)
    set_like(d, "SpawnZ", 0)
    set_like(d, "SpawnAngle", 0.0)
    set_like(d, "raining", 0)
    set_like(d, "thundering", 0)
    set_like(d, "rainTime", 0)
    set_like(d, "thunderTime", 0)
    set_like(d, "clearWeatherTime", 0)
    set_like(d, "WasModded", 1)

    # только наш датапак
    d["DataPacks"] = Compound({
        "Enabled": List([String("vanilla"), String("file/leafxup_diseases")]),
        "Disabled": List(),
    })
    # чистый лист: никаких босс-ивентов и запланированных функций старого мира
    d["CustomBossEvents"] = Compound()
    d["ScheduledEvents"] = List()

    df = d.get("DragonFight")
    if df is not None:
        set_like(df, "DragonKilled", 0)
        set_like(df, "PreviouslyKilled", 0)
        set_like(df, "NeedsStateScanning", 1)

    # ванильные правила для обычного выживания
    gr = d["GameRules"]
    for key, val in {
        "doMobSpawning": "true", "doFireTick": "true", "keepInventory": "false",
        "doDaylightCycle": "true", "doWeatherCycle": "true", "doInsomnia": "true",
        "mobGriefing": "true", "playersSleepingPercentage": "100",
        "doEntityDrops": "true", "doTileDrops": "true", "naturalRegeneration": "true",
        "showDeathMessages": "true", "maxEntityCramming": "24",
    }.items():
        if key in gr:
            gr[key] = String(val)

    # обычная генерация мира вместо плоского RPG-миpa
    wgs = d["WorldGenSettings"]
    wgs["seed"] = Long(SEED)
    set_like(wgs, "generate_features", 1)
    set_like(wgs, "bonus_chest", 0)
    dims = wgs["dimensions"]
    dims["minecraft:overworld"] = Compound({
        "generator": Compound({
            "settings": String("minecraft:overworld"),
            "biome_source": Compound({
                "preset": String("minecraft:overworld"),
                "type": String("minecraft:multi_noise"),
            }),
            "type": String("minecraft:noise"),
        }),
        "type": String("minecraft:overworld"),
    })

    # игрок: пустой старт в выживании, никаких вещей/атрибутов старого мира
    p = d["Player"]
    p["Inventory"] = List()
    p["EnderItems"] = List()
    p["Tags"] = List()
    set_like(p, "Health", 20.0)
    set_like(p, "foodLevel", 20)
    set_like(p, "foodSaturationLevel", 5.0)
    set_like(p, "foodExhaustionLevel", 0.0)
    set_like(p, "XpLevel", 0)
    set_like(p, "XpTotal", 0)
    set_like(p, "XpP", 0.0)
    set_like(p, "XpSeed", 0)
    set_like(p, "SelectedItemSlot", 0)
    set_like(p, "playerGameType", 0)
    set_like(p, "FallDistance", 0.0)
    set_like(p, "HurtTime", 0)
    set_like(p, "DeathTime", 0)
    set_like(p, "Air", 300)
    set_like(p, "Fire", -20)
    set_like(p, "PortalCooldown", 0)
    set_like(p, "FallFlying", 0)
    set_like(p, "Invulnerable", 0)
    set_like(p, "OnGround", 1)
    set_like(p, "SpawnForced", 1)
    set_like(p, "SpawnX", 0)
    set_like(p, "SpawnY", 69)
    set_like(p, "SpawnZ", 0)
    set_like(p, "seenCredits", 0)
    if "Pos" in p and len(p["Pos"]) == 3:
        p["Pos"][0] = Double(0.5)
        p["Pos"][1] = Double(70.0)
        p["Pos"][2] = Double(0.5)
    if "Motion" in p and len(p["Motion"]) == 3:
        for i in range(3):
            p["Motion"][i] = Double(0.0)
    if "LastDeathLocation" in p:
        del p["LastDeathLocation"]
    ab = p.get("abilities")
    if ab is not None:
        for k, v in {"invulnerable": 0, "mayfly": 0, "instabuild": 0, "mayBuild": 1}.items():
            if k in ab:
                set_like(ab, k, v)
        set_like(ab, "walkSpeed", 0.1)
        set_like(ab, "flySpeed", 0.05)
    rb = p.get("recipeBook")
    if rb is not None:
        if "recipes" in rb:
            rb["recipes"] = List()
        if "toBeDisplayed" in rb:
            rb["toBeDisplayed"] = List()
    p["attributes"] = List([
        Compound({"id": String("minecraft:max_health"), "base": Double(20.0)}),
        Compound({"id": String("minecraft:movement_speed"), "base": Double(0.10000000149011612)}),
        Compound({"id": String("minecraft:attack_damage"), "base": Double(1.0)}),
        Compound({"id": String("minecraft:attack_speed"), "base": Double(4.0)}),
        Compound({"id": String("minecraft:armor"), "base": Double(0.0)}),
        Compound({"id": String("minecraft:armor_toughness"), "base": Double(0.0)}),
        Compound({"id": String("minecraft:luck"), "base": Double(0.0)}),
        Compound({"id": String("minecraft:block_interaction_range"), "base": Double(4.5)}),
        Compound({"id": String("minecraft:entity_interaction_range"), "base": Double(3.0)}),
        Compound({"id": String("minecraft:oxygen_bonus"), "base": Double(0.0)}),
    ])

    f.save(path_out)


def zip_dir(src, arc_root, out_zip):
    with zipfile.ZipFile(out_zip, "w", zipfile.ZIP_DEFLATED) as z:
        for dirpath, _, files in sorted(os.walk(src)):
            for name in sorted(files):
                full = os.path.join(dirpath, name)
                arc = os.path.join(arc_root, os.path.relpath(full, src))
                z.write(full, arc)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--template", required=True, help="путь к исходному level.dat (1.21.4)")
    args = ap.parse_args()

    if os.path.isdir(STAGE):
        shutil.rmtree(STAGE)
    world = os.path.join(STAGE, "Leafxup_Diseases_World")
    os.makedirs(os.path.join(world, "datapacks", "leafxup_diseases"))
    mutate(args.template, os.path.join(world, "level.dat"))
    shutil.copytree(DATAPACK, os.path.join(world, "datapacks", "leafxup_diseases"), dirs_exist_ok=True)
    make_icon(os.path.join(world, "icon.png"))
    with open(os.path.join(world, "README.txt"), "w", encoding="utf-8") as f:
        f.write(
            "Leafxup Diseases — МОД НА ЗАБОЛЕВАНИЯ...\n"
            "=======================================\n"
            "Как играть: каждые 10 минут вы получаете случайное заболевание\n"
            "(как в видео Лификсапа leafxup). Болезни накапливаются и не\n"
            "пропадают после смерти. Молоко болезни НЕ лечит.\n\n"
            "Команды (печатать в чат, оператор не нужен):\n"
            "  /trigger ld_list    — список своих болезней\n"
            "  /trigger ld_next    — получить следующую болезнь сейчас\n"
            "  /trigger ld_pause   — пауза/возобновление таймера\n"
            "  /trigger ld_min1    — болезнь каждую минуту (короткий режим)\n"
            "  /trigger ld_min10   — болезнь каждые 10 минут (как в видео)\n"
            "  /trigger ld_upgrade — апгрейдер: ставка предметом в руке\n"
            "  /trigger ld_reset   — вылечить все болезни (для одиночной игры)\n\n"
            "Цель как в видео: пройти Майнкрафт и убить дракона, несмотря на болезни.\n"
            "Подробности и таблица всех 30 болезней — в README.md в репозитории.\n")

    world_zip = os.path.join(REPO, "Leafxup_Diseases_World.zip")
    zip_dir(world, "Leafxup_Diseases_World", world_zip)

    pack_zip = os.path.join(REPO, "leafxup_diseases_datapack.zip")
    with zipfile.ZipFile(pack_zip, "w", zipfile.ZIP_DEFLATED) as z:
        for dirpath, _, files in sorted(os.walk(DATAPACK)):
            for name in sorted(files):
                full = os.path.join(dirpath, name)
                z.write(full, os.path.relpath(full, DATAPACK))

    shutil.rmtree(STAGE, ignore_errors=True)
    print(f"OK: {world_zip}")
    print(f"OK: {pack_zip}")
    print(f"Сид мира: {SEED}")


if __name__ == "__main__":
    main()
