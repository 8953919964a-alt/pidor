#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Сборка готового хоррор-мира «Пеннивайз: красные шарики» (1.21.4).
Каркас level.dat берёт из существующего мира в репозитории
(Leafxup_Diseases_World.zip), заменяет название/сид/датапак.
Сама карта (особняк, канализация, цирк) строится датапаком при первом входе.

  python3 tools/build_horror_world.py
Выход: Horror_Pennywise_World.zip и horror_penny_datapack.zip
"""
import io
import json
import os
import shutil
import sys
import zipfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import nbtlib
from nbtlib import Byte, Compound, Float, Int, List, Long, String
import build_world

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.dirname(HERE)
DATAPACK = os.path.join(REPO, "horror-pennywise")
STAGE = os.path.join(REPO, ".horror_stage")
SEED = 666013


def main():
    template_zip = os.path.join(REPO, "Leafxup_Diseases_World.zip")
    with zipfile.ZipFile(template_zip) as z:
        level_data = z.read("Leafxup_Diseases_World/level.dat")
    os.makedirs(STAGE, exist_ok=True)
    tpl = os.path.join(STAGE, "template_level.dat")
    with open(tpl, "wb") as f:
        f.write(level_data)

    # отдельная папка v4: распаковка поверх старого мира оставляла старые чанки
    # и уже пройденный таймер скримера — пользователь попадал в обычный мир без скримера
    world = os.path.join(STAGE, "Horror_Pennywise_v4")
    os.makedirs(os.path.join(world, "datapacks", "horror_penny"))
    tmp_level = os.path.join(STAGE, "mutated_level.dat")
    build_world.mutate(tpl, tmp_level)

    # правим под хоррор: название, сид, только наш датапак, сложность — хардкорная
    f = nbtlib.load(tmp_level)
    d = f["Data"]
    d["LevelName"] = String("Пеннивайз: красные шарики")
    d["DataPacks"] = nbtlib.Compound({
        "Enabled": List([String("vanilla"), String("file/horror_penny")]),
        "Disabled": List(),
    })
    d["WorldGenSettings"]["seed"] = Long(SEED)
    if "Difficulty" in d:
        d["Difficulty"] = Byte(3)
    # только построенная карта: плоская генерация без структур и фич, без спауна ванильных мобов
    wgs = d["WorldGenSettings"]
    if "generate_features" in wgs:
        wgs["generate_features"] = Byte(0)
    wgs["dimensions"]["minecraft:overworld"] = Compound({
        "generator": Compound({
            "settings": Compound({
                "features": Byte(0),
                "biome": String("minecraft:plains"),
                "layers": List([
                    Compound({"block": String("minecraft:bedrock"), "height": Int(1)}),
                    Compound({"block": String("minecraft:stone"), "height": Int(59)}),
                    Compound({"block": String("minecraft:dirt"), "height": Int(3)}),
                    Compound({"block": String("minecraft:grass_block"), "height": Int(1)}),
                ]),
                "structure_overrides": List(),
                "lakes": Byte(0),
            }),
            "type": String("minecraft:flat"),
        }),
        "type": String("minecraft:overworld"),
    })
    if "doMobSpawning" in d["GameRules"]:
        d["GameRules"]["doMobSpawning"] = String("false")
    # плоский мир 1.21.4: слои от y=-64..-1, поверхность — трава на y=-1,
    # ноги игрока стоят на y=0 (SpawnY — блок под ногами). Раньше стоял y=65 — падение/неверный origin.
    if "Player" in d and "Pos" in d["Player"] and len(d["Player"]["Pos"]) == 3:
        d["Player"]["Pos"][0] = nbtlib.Double(0.5)
        d["Player"]["Pos"][1] = nbtlib.Double(0.0)
        d["Player"]["Pos"][2] = nbtlib.Double(0.5)
    if "SpawnY" in d:
        d["SpawnY"] = Int(-1)
    if "SpawnX" in d:
        d["SpawnX"] = Int(0)
    if "SpawnZ" in d:
        d["SpawnZ"] = Int(0)
    # смотрим ровно вперёд на юг — чтобы скример на 10-й секунде встал перед глазами, а не под землёй
    if "Player" in d and "Rotation" in d["Player"] and len(d["Player"]["Rotation"]) == 2:
        d["Player"]["Rotation"][0] = Float(0.0)
        d["Player"]["Rotation"][1] = Float(0.0)
    f.save(os.path.join(world, "level.dat"))

    shutil.copytree(DATAPACK, os.path.join(world, "datapacks", "horror_penny"), dirs_exist_ok=True)
    build_world.make_icon(os.path.join(world, "icon.png"))
    # ресурспак мира (resources.zip в корне мира подгружается сам): лицо Пеннивайза
    # огромным глифом шрифта horror:scream для скримера на весь экран
    face_png = os.path.join(REPO, "tools", "penny_scream.png")
    resources_zip = os.path.join(world, "resources.zip")
    with zipfile.ZipFile(resources_zip, "w", zipfile.ZIP_DEFLATED) as z:
        z.writestr("pack.mcmeta", json.dumps(
            {"pack": {"pack_format": 46, "description": "Пеннивайз: скример на весь экран"}},
            ensure_ascii=False))
        z.writestr("assets/horror/font/scream.json", json.dumps(
            {"providers": [{"type": "bitmap", "file": "horror:font/penny_scream.png",
                            "ascent": 140, "height": 256, "chars": ["\ue000"]}]},
            ensure_ascii=False))
        z.write(face_png, "assets/horror/textures/font/penny_scream.png")
    shutil.copy(resources_zip, os.path.join(REPO, "horror_scream_resourcepack.zip"))
    with open(os.path.join(world, "README.txt"), "w", encoding="utf-8") as fh:
        fh.write(
            "ПЕННИВАЙЗ: КРАСНЫЕ ШАРИКИ (хоррор-карта, ~10 минут)\n"
            "===================================================\n"
            "Заходи в мир — карта построится сама при первом входе.\n"
            "ВАЖНО: это папка Horror_Pennywise_v4. Старые папки Horror_Pennywise_World\n"
            "и Horror_Pennywise_v3 удали, иначе снова попадёшь в старый мир без скримера.\n"
            "На 5-й секунде — предупреждение, на 7/8/9 — отсчёт 3-2-1,\n"
            "на 10-й — скример на весь экран: лицо Пеннивайза. Не смотри долго.\n"
            "Ночь, дождь. Иди на восток по красным столбикам к особняку.\n\n"
            "Главы: 1) особняк и ржавый ключ наверху 2) решётка в подвал\n"
            "3) канализация: собери 5 красных шариков, прячься за бочки\n"
            "4) цирк: беги к выходу на востоке, не останавливайся\n\n"
            "Он не умирает. От него только бегать и прятаться вплотную к бочкам.\n"
            "Сброс прогресса: /trigger horror_reset\n")

    world_zip = os.path.join(REPO, "Horror_Pennywise_World.zip")
    build_world.zip_dir(world, "Horror_Pennywise_v4", world_zip)
    pack_zip = os.path.join(REPO, "horror_penny_datapack.zip")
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
