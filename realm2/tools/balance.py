"""Balance simulator for realm 2.

Walks the content in level order and reports how far a completionist gets, so
the curves can be tuned instead of guessed.  Prints a table that is copy-pasted
into docs/BALANCE.md.

Model
-----
* xp comes in three streams: quest rewards, boss kills, mob kills
* every reward is a percentage of the *current* level requirement, so the
  economy automatically follows the (extended) world-6 curve
* a player levels up as soon as `xp >= need[level]`, which is exactly what the
  in-game function `eivar2:xp/add` does
"""
from __future__ import annotations

import content as C

MAX_LEVEL = 100


class Sim:
    def __init__(self):
        self.lvl = 30
        self.xp = 0
        self.log: list[tuple[str, int, int, int]] = []

    def add(self, pct: float, source: str):
        if self.lvl >= MAX_LEVEL:
            return
        gain = int(round(pct / 100.0 * C.NEED[self.lvl]))
        self.xp += gain
        while self.lvl < MAX_LEVEL and self.xp >= C.NEED[self.lvl]:
            self.xp -= C.NEED[self.lvl]
            self.lvl += 1
        self.log.append((source, gain, self.lvl, self.xp))


def run(mob_kills_cap: int = 20000):
    sim = Sim()
    quests = sorted(C.QUESTS, key=lambda q: q["lvl"])
    for q in quests:
        sim.add(q["xp_pct"], f"quest{q['id']}:{q['kind']}")
    after_quests = sim.lvl
    for b in sorted(C.BOSSES, key=lambda b: b["lvl"]):
        sim.add(b["xp_pct"], f"boss{b['id']}")
    after_bosses = sim.lvl
    kills = 0
    r = 5
    xp_pct = C.mob_stats(150)["xp_pct"]
    while sim.lvl < MAX_LEVEL and kills < mob_kills_cap:
        sim.add(xp_pct, "mob")
        kills += 1
    return {
        "after_quests": after_quests,
        "after_bosses": after_bosses,
        "after_mobs": sim.lvl,
        "mob_kills": kills,
    }


def coverage(mob_kills: int = 3000) -> dict:
    """Share of the total xp requirement provided by each stream."""
    total = sum(C.NEED[l] for l in range(30, MAX_LEVEL))
    q_xp = sum(int(round(q["xp_pct"] / 100 * C.NEED[max(q["lvl"], 30)]))
               for q in C.QUESTS)
    b_xp = sum(int(round(b["xp_pct"] / 100 * C.NEED[max(b["lvl"], 30)]))
               for b in C.BOSSES)
    mob_pct = sum(C.mob_stats(i)["xp_pct"] for i in range(1, 151)) / 150
    m_xp = mob_kills * int(round(mob_pct / 100 * C.NEED[70]))
    return {
        "total": total,
        "quests": q_xp / total,
        "bosses": b_xp / total,
        "mobs": m_xp / total,
    }


if __name__ == "__main__":
    print("=== level curve")
    for lvl in (30, 31, 40, 50, 60, 70, 80, 90, 99):
        print(f"  lvl {lvl:3d}  need {C.NEED[lvl]:>12,}")
    print(f"  total xp 30->100: {sum(C.NEED[l] for l in range(30, 100)):,}")

    print("\n=== content")
    print(f"  mobs {len(C.MOBS)}  bosses {len(C.BOSSES)}  quests {len(C.QUESTS)}")
    for rid in range(1, 6):
        ms = [m for m in C.MOBS if m["region"] == rid]
        bs = [b for b in C.BOSSES if b["region"] == rid]
        print(f"  R{rid} lvl {ms[0]['lvl']}-{ms[-1]['lvl']}: "
              f"mob hp {ms[0]['hp']}-{ms[-1]['hp']} dmg {ms[0]['dmg']}-{ms[-1]['dmg']} | "
              f"boss hp {bs[0]['hp']}-{bs[-1]['hp']} dmg {bs[0]['dmg']}-{bs[-1]['dmg']}")

    res = run()
    print("\n=== progression")
    print(f"  after all 300 quests: lvl {res['after_quests']}")
    print(f"  after +90 bosses:     lvl {res['after_bosses']}")
    print(f"  after +{res['mob_kills']} mob kills: lvl {res['after_mobs']}")

    cov = coverage()
    print("\n=== xp coverage (3000 mob kills)")
    print(f"  total requirement: {cov['total']:,}")
    print(f"  quests {cov['quests']:.0%}  bosses {cov['bosses']:.0%}  mobs {cov['mobs']:.0%}")
