#!/usr/bin/env python3
"""Симуляция полного прохождения «Осколков Эйвара»: уровень 1 -> убийство Кровавой Баронессы.
100 независимых прогонов (Монте-Карло). Все цифры опыта/HP/респавнов — из датапака.
"""
import random, statistics, math

random.seed(20261226)

# --- кривая уровней: need[lvl] = XP нужно с уровня lvl на следующий (player/init + levelup)
NEED = {1: 533, 2: 1245, 3: 1350, 4: 1463, 5: 1585, 6: 1716, 7: 1858, 8: 2012, 9: 2780,
        10: 3007, 11: 3253, 12: 3642, 13: 5462, 14: 5904, 15: 6381, 16: 6897, 17: 9528,
        18: 10295, 19: 11557, 20: 13166, 21: 18272, 22: 20003, 23: 25797, 24: 27865,
        25: 36089, 26: 41730, 27: 50783, 28: 61483, 29: 72371, 30: 88051}
TOTAL_TO_30 = sum(NEED[l] for l in range(1, 30))          # 448 027
QUEST_XP_TOTAL = 80951                                     # сумма всех quest/done
QUEST_RATE = QUEST_XP_TOTAL / TOTAL_TO_30                  # квесты идут рядом с фармом

# --- мобы: (тип, mlvl, xp, hp_raw, зон спавна)  [spawn/*.mcfunction + kill/*.mcfunction]
MOBS = [
    ("boar",1,12,14,3),("thief",3,22,27,2),("bandit",3,20,29,4),("poacher",4,22,25,1),
    ("scare",4,28,36,2),("spider",5,30,38,3),("pirate",6,40,47,2),("venom",7,36,34,2),
    ("moonarcher",7,44,53,2),("corsair",8,46,49,2),("berserk",9,56,69,2),("drowned",9,48,60,3),
    ("witch",10,55,54,2),("restless",11,68,90,2),("digger",12,66,82,3),("bonearcher",13,76,94,2),
    ("golemling",13,60,55,2),("stray",15,85,94,3),("wolfman",17,98,126,2),("ember",19,115,119,3),
    ("burnt",21,135,182,3),("guard",23,160,225,3),("imp",26,190,263,2),("voidknight",28,240,366,2),
]
# --- боссы по порядку: (имя, mlvl, hp_raw, xp, mul)
BOSSES = [
    ("rook",5,264,220,1),("straw_king",6,352,350,1),("morra",8,440,450,1),("mirror",9,704,700,1),
    ("fang",10,528,700,1),("bog",12,616,750,1),("rena",12,704,900,1),("shaman",13,211,1100,5),
    ("stone",15,792,1100,1),("shepherd",15,194,1400,5),("plague",17,264,1500,5),("selga",19,229,1500,5),
    ("thunder",21,387,2200,5),("tyrant",23,282,2100,5),("king",25,352,4000,5),("arkh",30,528,6000,5),
]
WEAPON_T = {1: 4.0, 2: 7.0, 3: 10.8, 4: 14.5, 5: 18.2}   # amount меча по тиру (drop/tN)
MYTHIC_KING, MYTHIC_ARKH = 25.1, 29.3   # легендарный бонус x1.15 к мификам боссов


def tier_of(lvl):
    return 1 if lvl <= 4 else 2 if lvl <= 9 else 3 if lvl <= 14 else 4 if lvl <= 19 else 5


def scaled(amt, mlvl, lvl):
    """Новые правила xp/give: -25% за каждый уровень игрока выше mlvl, с 4+ — ноль."""
    if lvl <= mlvl:
        return amt
    d = lvl - mlvl
    return amt * (100 - 25 * d) // 100 if d < 4 else 0


def lognorm(median, sigma):
    return math.exp(random.gauss(math.log(median), sigma))


def run_sim():
    skill = random.uniform(0.8, 1.25)          # везение с гиром/гізом + стиль игры
    lvl, xp = 1, 0
    t = 0.0
    boss_time = farm_time = 0.0
    kills = deaths = 0
    boss_idx = 0
    boss_fails = 0
    grind_until = 0                            # после 3 неудач на боссе — докачка
    weapon_bonus = 0.0                         # мифик короля/Аркха

    def weapon():
        return weapon_bonus if weapon_bonus else WEAPON_T[tier_of(lvl)]

    def dps():
        pts = lvl - 1                                     # очки характеристик за уровни: 55% в Силу, 30% в Ловкость
        stat_mult = (1 + 0.01 * 0.55 * pts) * (1.15 + 0.01 * 0.30 * pts) / 1.15
        rar = 1.0 if weapon_bonus else 1.08              # редкость: игрок держит лучшее из выпавшего (редкое/эпика с элиток)
        return weapon() * 1.6 * (1 + 0.03 * (lvl - 1)) * 1.15 * skill * stat_mult * rar

    def gain(amount):
        nonlocal lvl, xp, t
        amount = int(amount * (1 + QUEST_RATE))     # рядом закрываются квесты (их XP)
        xp += amount
        lvls = 0
        while lvl < 30 and xp >= NEED[lvl]:
            xp -= NEED[lvl]; lvl += 1; lvls += 1
        if lvls:
            t += lvls * random.uniform(20, 70)      # походы к NPC сдавать квесты

    def best_mob():
        best, best_rate = None, 0.0
        for m in MOBS:
            name, mlvl, mxp, hp, zones = m
            if mlvl > lvl + 2:
                continue
            x = scaled(mxp, mlvl, lvl) + 0.05 * (8 * lvl + 30)   # элитки 5%
            if x <= 0:
                continue
            kt = hp / dps() * (0.95 + 0.05 * 2.2)
            cycle = kt + 6.0
            rate = x / max(cycle, 30.0 / (2 * zones))
            if rate > best_rate:
                best_rate, best = rate, m
        return best

    def farm_one():
        nonlocal t, farm_time, kills, deaths
        m = best_mob()
        if m is None:                                # стена опыта: арену никто не фармит — берём сильнейшего
            m = max(MOBS, key=lambda z: z[1])
        name, mlvl, mxp, hp, zones = m
        elite = random.random() < 0.05
        kt = hp / dps() * (2.2 if elite else 1.0) * random.uniform(0.85, 1.15)
        cyc = kt + lognorm(5.5, 0.55)                          # подход к следующему мобу
        if zones <= 2 and random.random() < 0.2:
            cyc += random.uniform(10, 25)                      # ожидание респавна зоны
        cyc = max(cyc, 30.0 / (2 * zones))
        t += cyc; farm_time += cyc; kills += 1
        g = scaled(mxp, mlvl, lvl)
        if elite:
            g = 8 * lvl + 30
        gain(g)
        pd = min(0.05, 0.008 + 0.012 * max(0, mlvl - lvl))
        if random.random() < pd:                               # смерть от трэша — возврат
            deaths += 1
            dead_t = random.uniform(25, 50)
            t += dead_t; farm_time += dead_t

    def fight_boss(b):
        """Возвращает True при победе. Время боя — в t и boss_time."""
        nonlocal t, boss_time, boss_fails, weapon_bonus
        name, mlvl, hp, bxp, mul = b
        travel = random.uniform(20, 60)
        t += travel; boss_time += travel
        exp_tier = tier_of(mlvl)
        gap = exp_tier - tier_of(lvl)
        pwin = 0.62 + 0.05 * (lvl - mlvl) + (skill - 1) * 0.4 - (0.15 if gap > 0 else 0)
        pwin = max(0.08, min(0.95, pwin))
        dur = hp / (dps() * random.uniform(0.45, 0.65))
        if random.random() < pwin:
            t += dur; boss_time += dur
            gain(scaled(bxp, mlvl, lvl))
            if name == "king":
                weapon_bonus = MYTHIC_KING
            if name == "arkh":
                weapon_bonus = MYTHIC_ARKH
            boss_fails = 0
            return True
        partial = dur * random.uniform(0.4, 0.9)
        back = random.uniform(30, 60)
        t += partial + back; boss_time += partial + back
        boss_fails += 1
        return False

    # --- основная цепочка до Аркха
    while boss_idx < len(BOSSES):
        b = BOSSES[boss_idx]
        if lvl >= b[1] - 1 and lvl >= grind_until:
            if fight_boss(b):
                boss_idx += 1
            elif boss_fails >= 3:
                grind_until = min(30, lvl + 2)   # кап уровня игры — 30
                boss_fails = 0
        else:
            farm_one()
        if t > 48 * 3600:
            break

    # --- Баронесса: финал главы 1 (калибровка: HP 1840, слуги крепче; игрок с характеристиками и редкостью: медиана ~365 с на 30 ур. с легендарным оружием Аркха, ~42% побед за попытку)
    ref_dps = MYTHIC_ARKH * 1.6 * (1 + 0.03 * 29) * 1.15
    attempts = 0
    while True:
        attempts += 1
        travel = random.uniform(20, 60)
        t += travel; boss_time += travel
        dur = 365 * (ref_dps / dps()) * lognorm(1.0, 0.25)   # HP 1188->1840, слуги крепче/чаще; откаты способностей БЕЗ изменений
        wadj = 0.0 if weapon_bonus >= MYTHIC_ARKH else (-0.08 if weapon_bonus >= MYTHIC_KING else -0.2)
        pwin = max(0.08, min(0.75, 0.42 + 0.03 * (lvl - 30) + (skill - 1) * 0.5 + wadj))   # после усиления: ~42% за попытку на 30 ур. с легендарным оружием Аркха
        if random.random() < pwin:
            t += dur; boss_time += dur
            break
        partial = dur * random.uniform(0.3, 0.8)
        back = random.uniform(40, 80)
        t += partial + back; boss_time += partial + back
        deaths += 1
        if attempts > 40 or t > 72 * 3600:
            t += dur   # страховка от зацикливания
            break

    return dict(total=t, lvl=lvl, attempts=attempts, kills=kills, deaths=deaths,
                boss_time=boss_time, farm_time=farm_time)


def fmt(sec):
    h = int(sec // 3600); m = int((sec % 3600) // 60)
    return f"{h} ч {m:02d} мин"


def main():
    runs = [run_sim() for _ in range(100)]
    totals = sorted(r["total"] for r in runs)
    q = lambda p: totals[min(99, int(p * 100))]
    print(f"100 прогонов. Медиана: {fmt(statistics.median(totals))} | "
          f"среднее: {fmt(statistics.mean(totals))} | P10 {fmt(q(0.10))} | P90 {fmt(q(0.90))} | "
          f"мин {fmt(totals[0])} | макс {fmt(totals[-1])}")
    print(f"Уровень к Баронессе (медиана): {int(statistics.median(r['lvl'] for r in runs))} "
          f"(диапазон {min(r['lvl'] for r in runs)}-{max(r['lvl'] for r in runs)})")
    print(f"Попыток Баронессы: медиана {int(statistics.median(r['attempts'] for r in runs))}, "
          f"среднее {statistics.mean(r['attempts'] for r in runs):.1f}, макс {max(r['attempts'] for r in runs)}")
    print(f"Убийств мобов за прохождение: медиана {int(statistics.median(r['kills'] for r in runs))} "
          f"(диапазон {min(r['kills'] for r in runs)}-{max(r['kills'] for r in runs)})")
    print(f"Смертей: медиана {int(statistics.median(r['deaths'] for r in runs))}")
    bt = statistics.median(r["boss_time"] for r in runs)
    ft = statistics.median(r["farm_time"] for r in runs)
    print(f"Медианное разбиение: фарм+дороги {fmt(ft)}, боссы {fmt(bt)}")
    print("Первые 5 прогонов:", [fmt(r["total"]) for r in runs[:5]])


if __name__ == "__main__":
    main()
