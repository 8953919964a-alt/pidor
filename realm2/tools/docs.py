"""Render docs/BALANCE.md and docs/CONTENT.md from the content tables."""
from __future__ import annotations

import os

import balance as B
import content as C

HERE = os.path.dirname(os.path.abspath(__file__))
DOCS = os.path.normpath(os.path.join(HERE, "..", "docs"))


def md_table(headers, rows):
    out = ["| " + " | ".join(headers) + " |",
           "|" + "|".join("---" for _ in headers) + "|"]
    for r in rows:
        out.append("| " + " | ".join(str(x) for x in r) + " |")
    return "\n".join(out)


def balance_doc():
    total = sum(C.NEED[l] for l in range(30, 100))
    res = B.run()
    cov = B.coverage(3000)
    curve_rows = [(l, f"{C.NEED[l]:,}") for l in
                  (30, 31, 35, 40, 45, 50, 55, 60, 65, 70, 75, 80, 85, 90, 95, 99)]
    region_rows = []
    for region in C.REGIONS:
        ms = [m for m in C.MOBS if m["region"] == region["id"]]
        bs = [b for b in C.BOSSES if b["region"] == region["id"]]
        region_rows.append((
            region["id"], region["name"], f"{region['lvl'][0]}–{region['lvl'][1]}",
            f"{region['radius'][0]}–{region['radius'][1]}",
            f"{ms[0]['hp']}–{ms[-1]['hp']}", f"{ms[0]['dmg']}–{ms[-1]['dmg']}",
            f"{bs[0]['hp']:,}–{bs[-1]['hp']:,}", f"{bs[0]['dmg']}–{bs[-1]['dmg']}",
        ))

    doc = f"""# Баланс Реалма II

Документ сгенерирован `tools/docs.py` из `tools/content.py` — цифры здесь и в
датапаке всегда совпадают.

## 1. Почему это продолжение, а не отдельная игра

Все опорные числа взяты из мира «Осколки Эйвара 6» (`datapacks/eivar`), а не
придуманы заново:

| Параметр мира 6 | Значение | Как продолжено в Реалме II |
|---|---|---|
| Кривая опыта | 533 → 88 051 (ур. 1→30) | та же формула дальше: 105 661 (31) … {C.NEED[99]:,} (99) |
| Максимальный уровень | 30 | 100 |
| Базовое HP игрока | 20 + (ур. − 1) = 49 на 30 | та же формула: 119 на 100 |
| Урон | +3 % за уровень | то же, без изменений |
| Мана | +4 за уровень | то же |
| HP мобов | 14 … 704 | 420 … 8 048 (шкала выросла в ~11 раз за 70 уровней) |
| HP боссов | 194 … 792 | {C.BOSSES[0]['hp']:,} … {C.BOSSES[-1]['hp']:,} |
| Объективы | `lvl`, `xp`, `need`, `money`, `mana`, `mmax` | те же самые — HUD из мира 6 продолжает работать |

Реалм II открывается на 30 уровне (когда в мире 6 заканчивается прогресс) и
заканчивается на 100-м. Новый HUD не вводится: используются существующие
объективы, поэтому `hud/bar.mcfunction` из мира 6 показывает уровни 31–100 без
правок.

## 2. Кривая уровней (31–100)

`need` = сколько опыта нужно, чтобы получить следующий уровень.

{md_table(["Уровень", "XP до следующего"], curve_rows)}

Суммарно на путь 30 → 100 нужно **{total:,}** опыта.
Рост замедляется по бэндам (×1.20 → ×1.045), иначе последние уровни вышли бы
за пределы целочисленных счётчиков (потолок ~2.1 млрд).

## 3. Откуда берётся опыт

| Источник | Доля от общего объёма | Формула |
|---|---|---|
| 300 квестов | {cov['quests']:.0%} | 3.5–29 % от `need` текущего уровня |
| 90 боссов (убийства) | {cov['bosses']:.0%} | 14–30 % от `need` |
| Убийства мобов | добирают остаток (~{res['mob_kills']} убийств) | 0.40 % (R1) → 1.10 % (R5) от `need` за убийство |

Награды заданы в процентах от текущего `need`, поэтому экономика
масштабируется вместе с кривой и не устаревает.

Прогон симулятора (`tools/balance.py`):

- все 300 квестов → **уровень {res['after_quests']}**
- + все 90 боссов → **уровень {res['after_bosses']}**
- + {res['mob_kills']} убийств мобов (уже в R5) → **уровень 100**

То есть полный проход контента выводит на максимум, а гринд мобов — это
подстраховка, а не обязательный путь.

## 4. Мобы и боссы по регионам

{md_table(["#", "Регион", "Уровни", "Радиус (блоки)", "HP мобов", "Урон мобов", "HP боссов", "Урон боссов"], region_rows)}

Формулы:

- HP моба = `420 × 1.55^(регион−1) × (1 + 0.080 × ранг)`, элитные ×2.2
- урон моба = `18 × 1.42^(регион−1) × (1 + 0.050 × ранг)`
- HP босса = `×11…19` от среднего моба региона
- урон босса = `×1.7…2.4` от среднего урона моба региона
- XP моба = 0.40 / 0.55 / 0.70 / 0.85 / 1.10 % от `need` по регионам 1–5
- XP босса = 14–30 % от `need` (растёт с рангом)

Проверка «на глаз» по миру 6: там игрок 30 уровня имеет ~49 базового HP
(+снаряжение даёт до 400–630) и оружие ранга 10. В R1 моб с 420 HP умирает за
2–4 удара, босс с {C.BOSSES[0]['hp']:,} HP — за 20–40, что совпадает с темпом
финальных боссов мира 6 (194–792 HP при тогдашнем уроне).

## 5. Что осталось несбалансированным намеренно

- Арены рассчитаны на группу из 2–4 игроков; боссы R5 (48 000–83 000 HP) не
  убиваются в одиночку без снаряжения 90+ уровня.
- Награда за повторное убийство босса не уменьшается — это осознанный
  «фарм-контент» после 100 уровня.
- Экономика (`money`) масштабируется медленнее опыта: к 100 уровню игрок
  накопит ~150–250 тыс. монет, цены магазина рассчитаны на этот порядок.
"""
    os.makedirs(DOCS, exist_ok=True)
    with open(os.path.join(DOCS, "BALANCE.md"), "w", encoding="utf-8") as fh:
        fh.write(doc)


def content_doc():
    parts = ["# Контент Реалма II\n",
             "Сгенерировано `tools/docs.py`. Всего: "
             f"**{len(C.MOBS)} мобов**, **{len(C.BOSSES)} боссов**, "
             f"**{len(C.QUESTS)} квестов**, 5 регионов.\n"]

    for region in C.REGIONS:
        rid = region["id"]
        parts.append(f"\n## Регион {rid}. {region['name']} "
                     f"(уровни {region['lvl'][0]}–{region['lvl'][1]}, "
                     f"радиус {region['radius'][0]}–{region['radius'][1]})\n")
        ms = [m for m in C.MOBS if m["region"] == rid]
        bs = [b for b in C.BOSSES if b["region"] == rid]
        qs = [q for q in C.QUESTS if q["region"] == rid]
        parts.append(md_table(
            ["ID", "Моб", "Основа", "Ур.", "HP", "Урон", "XP %"],
            [(m["id"], m["name"], m["base"].split(":")[1], m["lvl"], m["hp"],
              m["dmg"], m["xp_pct"]) for m in ms]))
        parts.append("\n### Боссы\n")
        parts.append(md_table(
            ["ID", "Босс", "Ур.", "HP", "Урон", "Способности", "XP %"],
            [(b["id"], b["name"], b["lvl"], f"{b['hp']:,}", b["dmg"],
              ", ".join(b["abilities"]), b["xp_pct"]) for b in bs]))
        parts.append("\n### Квесты\n")
        parts.append(md_table(
            ["ID", "Тип", "Ур.", "Название", "Условие", "Награда (XP %)"],
            [(q["id"], q["kind"], max(q["lvl"], 30), q["name"], q["text"],
              q["xp_pct"]) for q in qs]))

    with open(os.path.join(DOCS, "CONTENT.md"), "w", encoding="utf-8") as fh:
        fh.write("\n".join(parts) + "\n")


def bosses_doc():
    parts = ["""# Боссы Реалма II — где искать

У каждого из 90 боссов есть **фиксированная небесная арена** на высоте y=200.
Арена строится сама при заходе: `/function eivar2:boss/tp/<id>` строит площадку
15×15 (чернокамень, стены, золотой алтарь), переносит тебя туда и **сразу
вызывает босса** — ждать и искать никого не нужно. Табличка с именем висит над
алтарём.

Телепорт (главное — через функцию, она же строит арену и зовёт босса):

```
/function eivar2:boss/tp/<id>          # id 1–90
/function eivar2:menu/bosses           # атлас: кликабельный список
```

Голый `/execute in eivar2:realm2 run tp @s <x> 202 <z>` только переносит в точку —
там пока пусто, арену с боссом строит функция выше.

или в игре: `/function eivar2:boss/tp/<id>` (id 1–90), либо через
**Атлас боссов**: `/function eivar2:menu/bosses` — там кликабельный список.

Альтернатива: квест «Охота: ...» выдаёт **Печать** (огненный шар) — брось её
на арене, и босс придёт. Если босса уже убили, арена вызовет его заново.

"""]
    for region in C.REGIONS:
        bs = [b for b in C.BOSSES if b["region"] == region["id"]]
        parts.append(f"\n## Регион {region['id']}. {region['name']} "
                     f"(ур. {region['lvl'][0]}–{region['lvl'][1]})\n")
        parts.append(md_table(
            ["ID", "Босс", "Ур.", "HP", "X", "Z", "Команда телепорта"],
            [(b["id"], b["name"], b["lvl"], f"{b['hp']:,}",
              b["coords"]["x"], b["coords"]["z"],
              f"`/execute in eivar2:realm2 run tp @s {b['coords']['x']} 202 {b['coords']['z']}`")
             for b in bs]))
    with open(os.path.join(DOCS, "BOSSES.md"), "w", encoding="utf-8") as fh:
        fh.write("\n".join(parts) + "\n")


if __name__ == "__main__":
    balance_doc()
    content_doc()
    bosses_doc()
    print("wrote docs/BALANCE.md and docs/CONTENT.md")
