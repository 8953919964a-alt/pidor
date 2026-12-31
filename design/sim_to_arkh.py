#!/usr/bin/env python3
"""Симуляция полного прохождения «Эйвары II» (кап 5 ур.) — от спавна до убийства Архаэля.
Все числа — из gen_eiv2.py (MOBS/BOSSES/NEEDTAB/квесты) и BossManager.Def:
  NEEDTAB старая {1:120, 2:300, 3:600, 4:1000}; v70: весь опыт (мобы/квесты/боссы) урезан x0.34 — темп прохождения прежний; треш даёт полный xp/money за убийство;
  боссы: первый килл полный xp/money, повторы xp//5, money//3 (логика мода);
  осколок с босса — 40% на килл; босс-лут звёзд: star_s 80% x2-4, star_b 35%.
Заточка — модовая (v68): шансы 85/78/70/..., цена 10+15*lvl монет, обычная звезда при провале
ломает (перекрафт оружия той же тиры), благословенная при провале снимает 1 уровень.
Допущения модели (отмечены в логе): цепочка квестов идёт как задумано (включая сдачу «Рук из озера»,
в игре для stage=21 пока нет кнопки — отдельный фикс); оружие по этапам: T1 старт -> T2 перед элиткой3 ->
T3 перед боссами ур.4; класс — мечник.
"""
import random, statistics, math

random.seed(20261231)

NEED = {1: 120, 2: 300, 3: 600, 4: 1000}   # СТАРАЯ кривая (v70: опыт с мобов/квестов/боссов урезан коэффициентом XP_SCALE)          # NEEDTAB из gen_eiv2.py, кап — 5 уровень
CHANCE = [85, 78, 70, 60, 50, 42, 34, 26, 18, 12]  # заточка (Sharpen.CHANCE)
CAP = 5
XP_SCALE = 0.34

# (key, lvl, hp, xp, money, zones) — MOBS из gen_eiv2.py
MOBS = [
    ("vor",       1, 12, 12, 5, 3), ("toplyak", 2, 18, 18, 7, 2), ("reed",     2, 14, 18, 5, 3),
    ("slime",     2, 22, 26, 3, 2), ("boar",    2, 20, 30, 7, 3), ("drowner",  2, 22, 36, 9, 3),
    ("overseer",  3, 60, 45, 20, 2), ("keeper",  3, 55, 50, 22, 2),          # элитки ур.3
    ("shadow",    4, 80, 70, 28, 2), ("captain", 4, 105, 90, 34, 2),
    ("leviathan", 4, 135, 120, 45, 1),                                       # Левиафан
]
BOSSES = {  # key: (lvl, hp, xp, money, respawn_s, tier_req)
    "mage":   (3, 120, 400, 200, 300, 2),
    "hybrid": (4, 150, 550, 300, 300, 3),
    "phys":   (4, 180, 700, 400, 300, 3),
    "baron":  (4, 240, 1100, 800, 600, 3),
    "arkh":   (5, 350, 1500, 2000, 1200, 3),
}
BOSS_NAMES = {"mage": "Хранитель Маяка", "hybrid": "Страж Карьера", "phys": "Громила Залива",
              "baron": "Хозяйка Глубин", "arkh": "Архаэль, Утопший Бог"}
# оружие мечника по этапам: (имя, урон, крит%, тир)
WEAPONS = {"sword_t1": (4.5, 12, 1), "sword_t2l": (6.5, 22, 2), "sword_t3": (8.0, 14, 3)}


def lognorm(median, sigma):
    return math.exp(random.gauss(math.log(median), sigma))


def fmt(sec):
    h = int(sec // 3600); m = int((sec % 3600) // 60)
    return f"{h}ч {m:02d}м"


def fmt_dur(sec):
    return f"{int(sec)}с" if sec < 90 else fmt(sec)


class Sim:
    def __init__(self, verbose=False):
        self.verbose = verbose
        self.skill = random.uniform(0.85, 1.20)
        self.lvl = 1; self.xp = 0; self.money = 50
        self.t = 0.0
        self.weapon = "sword_t1"; self.enh = 0
        self.star_s = 0; self.star_b = 0; self.shards = 0
        self.kills = 0; self.deaths = 0
        self.boss_attempts = {}
        self.boss_first_done = set()
        self.log = []
        self.step = 0

    # ---------- helpers ----------
    def say(self, text):
        self.step += 1
        self.log.append(f"{self.step:>3}. [{fmt(self.t)}] {text}")

    def gain(self, xp=0, money=0, why=""):
        self.xp += int(round(xp * XP_SCALE)); self.money += money
        while self.lvl < CAP and self.xp >= NEED[self.lvl]:
            self.xp -= NEED[self.lvl]; self.lvl += 1
            if self.verbose:
                self.say(f"⬆ УРОВЕНЬ {self.lvl} ({why})")

    def dps(self):
        dmg, crit, _ = WEAPONS[self.weapon]
        return dmg * (1 + 0.12 * self.enh) * 1.6 * (1 + 0.15 * crit / 100.0) * self.skill

    def travel(self, lo=20, hi=60):
        self.t += random.uniform(lo, hi)

    def best_mob(self, allowed):
        best, br = None, 0.0
        for m in MOBS:
            if m[0] not in allowed:
                continue
            key, mlvl, hp, xp, money, zones = m
            kt = hp / self.dps()
            cyc = max(kt + 6.0, 30.0 / (2 * zones))
            rate = (xp + money * 0.05) / cyc
            if rate > br:
                br, best = rate, m
        return best

    def farm_one(self, allowed, progress=None):
        m = self.best_mob(allowed)
        key, mlvl, hp, xp, money, zones = m
        kt = hp / self.dps() * random.uniform(0.85, 1.15)
        cyc = max(kt + lognorm(5.5, 0.55), 30.0 / (2 * zones))
        self.t += cyc; self.kills += 1
        self.gain(xp, money, f"фарм {key}")
        if progress is not None:
            progress.append(key)
        pd = min(0.05, 0.008 + 0.012 * max(0, mlvl - self.lvl))
        if random.random() < pd:
            self.deaths += 1
            self.t += random.uniform(25, 50)

    def farm_until_level(self, target, allowed):
        n0 = self.kills
        while self.lvl < target and self.t < 72 * 3600:
            self.farm_one(allowed)
        return self.kills - n0

    def sharpen(self, target_enh, why):
        """Точим текущее оружие до +target_enh. Обычная звезда до +2, дальше благословенная."""
        tries = 0
        while self.enh < target_enh and tries < 12:
            tries += 1
            kind = 0 if self.enh < 2 else 1
            if kind == 0 and self.star_s == 0:
                if self.star_b > 0:
                    kind = 1
                elif self.money >= 60:
                    self.money -= 60; self.star_s += 1
                    if self.verbose:
                        self.say(f"⭐ Покупка обычной звезды у Миры (−60 монет, осталось {self.money})")
            if kind == 1 and self.star_b == 0:
                kind = 0
                if self.star_s == 0 and self.money >= 60:
                    self.money -= 60; self.star_s += 1
            cost = 10 + 15 * self.enh
            if self.money < cost:
                self.farm_until_level(self.lvl, {m[0] for m in MOBS if m[1] <= 2})
            self.money -= cost
            if kind == 0:
                self.star_s -= 1
            else:
                self.star_b -= 1
            roll = random.randint(1, 100)
            ch = CHANCE[self.enh]
            starname = "благословенная" if kind else "обычная"
            if roll <= ch:
                self.enh += 1
                if self.verbose:
                    self.say(f"🔨 Заточка {self.weapon} +{self.enh} ({starname}, {cost} монет, шанс {ch}%): УСПЕХ [{why}]")
            else:
                if kind == 1:
                    self.enh = max(0, self.enh - 1)
                    if self.verbose:
                        self.say(f"🔨 Заточка {self.weapon} ({starname}, шанс {ch}%): провал — благословенная спасает, теперь +{self.enh} [{why}]")
                else:
                    self.enh = 0
                    self.t += 600  # перекрафт той же тиры
                    if self.verbose:
                        self.say(f"🔨 Заточка {self.weapon} ({starname}, шанс {ch}%): ПРОВАЛ — оружие сломано, перекрафт той же тиры (+10 мин) [{why}]")
        return tries

    def boss_loot(self, first):
        got = []
        if random.random() < 0.8:
            n = random.randint(2, 4); self.star_s += n; got.append(f"star_s ×{n}")
        if random.random() < 0.35:
            self.star_b += 1; got.append("star_b ×1")
        if random.random() < 0.4:
            self.shards += 1; got.append("осколок ×1")
        return got

    def fight_boss(self, key):
        blvl, hp, bxp, bmoney, resp, tier_req = BOSSES[key]
        nm = BOSS_NAMES[key]
        att = 0
        while self.t < 72 * 3600:
            att += 1
            self.boss_attempts[key] = self.boss_attempts.get(key, 0) + 1
            self.travel()
            wtier = WEAPONS[self.weapon][2]
            pwin = 0.62 + 0.05 * (self.lvl - blvl) + (self.skill - 1) * 0.5 - (0.18 if wtier < tier_req else 0)
            pwin = max(0.08, min(0.95, pwin))
            dur = hp / (self.dps() * random.uniform(0.5, 0.7))
            if random.random() < pwin:
                self.t += dur
                first = key not in self.boss_first_done
                self.boss_first_done.add(key)
                gx = bxp if first else bxp // 5
                gm = bmoney if first else bmoney // 3
                self.gain(gx, gm, f"босс {key}")
                loot = self.boss_loot(first)
                if self.verbose:
                    self.say(f"👑 {nm} (ур.{blvl}, HP {hp}): ПОБЕДА с попытки {att} за ~{fmt_dur(dur)} боя; "
                             f"+{gx} xp, +{gm} монет{f'; лут: ' + ', '.join(loot) if loot else ''} "
                             f"(ур.{self.lvl}, xp {self.xp}, монет {self.money})")
                return att
            partial = dur * random.uniform(0.4, 0.9)
            self.t += partial + random.uniform(30, 60)
            self.deaths += 1
            if self.verbose:
                self.say(f"👑 {nm}: попытка {att} — поражение (шанс был {pwin:.0%}), откат ~{fmt(partial + 45)}")
            if att >= 8:  # перестраховка: докачка и повтор
                self.farm_until_level(min(CAP, self.lvl + 1), {m[0] for m in MOBS if m[1] <= self.lvl + 1})
                att = 0
        return att

    def fight_elite(self, key, label):
        m = next(x for x in MOBS if x[0] == key)
        _, mlvl, hp, xp, money, _ = m
        att = 0
        while self.t < 72 * 3600:
            att += 1
            self.travel(15, 45)
            pwin = max(0.15, min(0.95, 0.72 + 0.05 * (self.lvl - mlvl) + (self.skill - 1) * 0.4))
            dur = hp / (self.dps() * random.uniform(0.6, 0.8))
            if random.random() < pwin:
                self.t += dur
                self.gain(xp, money, label)
                if self.verbose:
                    self.say(f"⚔ {label} (ур.{mlvl}, HP {hp}): победа с попытки {att} (~{fmt_dur(dur)} боя); +{xp} xp, +{money} монет (ур.{self.lvl}, монет {self.money})")
                return att
            self.t += dur * random.uniform(0.4, 0.8) + random.uniform(25, 50)
            self.deaths += 1
            if self.verbose:
                self.say(f"⚔ {label}: попытка {att} — поражение (шанс {pwin:.0%}), возврат к месту")
        return att

    # ---------- главный сценарий по квестам ----------
    def run(self):
        V = self.verbose
        trash12 = {m[0] for m in MOBS if m[1] <= 2}
        if V:
            self.say("СПАВН у повозки (991, 71, 178): уровень 1, 50 монет, хлеб ×6. Идём к Наставнику Олафу.")
            self.say(f"⚔ Выбран класс МЕЧНИК: стартовый sword_t1 (урон 4.5, крит 12%) + броня T1. Скилл игрока: {self.skill:.2f}.")
            self.say("🗣 Старейшина Ульрик: квест «Первые мобы» (этап 1, нужно 10 тварей). Взят (+10 xp).")
        self.gain(10, 0, "квест взят")

        prog = []
        while len(prog) < 10 and self.t < 72 * 3600:
            self.farm_one(trash12, prog)
        if V:
            self.say(f"⚔ Фарм: 10 тварей (types 1-6) забито, суммарно убийств {self.kills}. Сдаём Ульрику.")
        self.travel()
        self.gain(120, 50, "q1turn"); self.star_s += 1
        if V:
            self.say(f"✔ «Первые мобы» сдано: +120 xp, +50 монет, star_s ×1 → ур.{self.lvl}, монет {self.money}.")

        if V:
            self.say("🗣 «Руки из озера»: собрать 8 Цветков залива (узлы у города и по берегу).")
        self.t += 8 * random.uniform(35, 70) + 120
        self.gain(150, 60, "q2turn"); self.star_s += 1
        if V:
            self.say(f"✔ Цветы сданы: +150 xp, +60 монет, star_s ×1 → ур.{self.lvl}, монет {self.money} (этап 3).")

        if V:
            self.say("⚒ Прибрежные мобы уже слабоваты — докачиваемся до 3 уровня (нужно 1200 xp суммарно) и берём T2.")
        n = self.farm_until_level(3, trash12 | {"overseer", "keeper"})
        if V:
            if n:
                self.say(f"⚔ Фарм до ур.3: ещё {n} убийств (ур.{self.lvl}, монет {self.money}).")
            else:
                self.say(f"⚔ Докачка не понадобилась: уровень 3 уже взят с квестов (монет {self.money}).")
        self.t += 300
        self.weapon = "sword_t2l"
        if V:
            self.say("⚔ Куплен/скрафчен sword_t2l (урон 6.5, крит 22%) — тир 2 под элитку и босса ур.3.")

        self.fight_elite("overseer", "Элитка ур.3 Надзиратель")
        self.gain(250, 100, "q3turn"); self.star_s += 1
        self.t += 60
        if V:
            self.say(f"✔ Квест этапа 3 сдан: +250 xp, +100 монет, star_s ×1, хлеб ×4 → ур.{self.lvl}, монет {self.money}.")

        self.sharpen(1, "перед боссом ур.3")
        if V:
            self.say(f"К Хранителю Маяка (северная арена, ур.3, HP 120). Оружие: {self.weapon} +{self.enh}.")
        self.fight_boss("mage")
        self.gain(400, 150, "q4turn"); self.star_b += 1
        if V:
            self.say(f"✔ Босс ур.3 повержен и сдан: +400 xp (квест), +150 монет, star_b ×1 → ур.{self.lvl}, монет {self.money} (этап 5: три босса ур.4).")

        self.t += random.uniform(1800, 2700)  # крафт sword_t3 из материалов
        self.weapon = "sword_t3"; self.enh = 0
        if V:
            self.say(f"⚒ Скрафчен sword_t3 (урон 8.0, крит 14%) — тир 3 под боссов ур.4 (~{fmt(2200)} фарма материалов).")
        self.sharpen(2, "перед боссами ур.4")

        for key in ("hybrid", "phys", "baron"):
            self.fight_boss(key)
            if key == "phys":
                self.sharpen(3, "перед Хозяйкой Глубин")
        self.gain(500, 300, "q5turn"); self.star_b += 1
        if V:
            self.say(f"✔ Три босса ур.4 повержены и сданы: +500 xp, +300 монет, star_b ×1 → ур.{self.lvl}, монет {self.money} (этап 6: Левиафан).")

        self.fight_elite("leviathan", "Левиафан-молодняк")
        self.gain(900, 600, "q6turn"); self.star_b += 2
        if V:
            self.say(f"✔ Левиафан повержен и сдан: +900 xp, +600 монет, star_b ×2 → ур.{self.lvl}, монет {self.money} (этап 7: нужны 3 осколка).")

        guard = 0
        while self.shards < 3 and self.t < 72 * 3600 and guard < 12:
            guard += 1
            key = random.choice(["mage", "hybrid", "phys", "baron"])
            resp = BOSSES[key][4]
            self.t += resp
            if V:
                self.say(f"🔹 Не хватает осколков ({self.shards}/3): респаун-абьюз {BOSS_NAMES[key]} — ожидание {fmt(resp)}, повторное убийство.")
            self.fight_boss(key)
        if V:
            self.say(f"🌀 Осколков: {self.shards}. У врат (этап 7): −3 осколка, ворота открыты. Осталось осколков: {self.shards - 3 if self.shards >= 3 else self.shards}.")

        self.sharpen(3, "перед Архаэлем")
        if V:
            self.say(f"👑 АРХАЭЛЬ, Утопший Бог (ур.{self.lvl}, HP 350, Кольцевая арена). Оружие: {self.weapon} +{self.enh}, звёзд: обычных {self.star_s}, благословенных {self.star_b}, монет {self.money}.")
        self.fight_boss("arkh")
        if V:
            self.say(f"🏆 АРХАЭЛЬ ПОВЕРЖЕН. Итог прогона: {fmt(self.t)}, ур.{self.lvl}, убийств треша {self.kills}, смертей {self.deaths}, "
                     f"монет {self.money}, звёзд обычных {self.star_s} / благословенных {self.star_b}.")
        return dict(total=self.t, lvl=self.lvl, kills=self.kills, deaths=self.deaths,
                    attempts=dict(self.boss_attempts), money=self.money,
                    star_s=self.star_s, star_b=self.star_b)


def main():
    # подробный прогон — шаг за шагом в файл
    sim = Sim(verbose=True)
    det = sim.run()
    with open('design/sim_arkh_walkthrough.txt', 'w', encoding='utf-8') as f:
        f.write("ПОДРОБНОЕ ПРОХОЖДЕНИЕ (один прогон, seed 20261231):\n")
        f.write('\n'.join(sim.log))
        f.write("\n")
    print("=== ПОДРОБНЫЙ ПРОГОН (первые 200 строк лога ниже, полный — в design/sim_arkh_walkthrough.txt) ===")
    for ln in sim.log[:200]:
        print(ln)
    if len(sim.log) > 200:
        print(f"... (всего шагов: {len(sim.log)})")

    random.seed(777)
    runs = [Sim().run() for _ in range(200)]
    totals = sorted(r["total"] for r in runs)
    q = lambda p: totals[min(199, int(p * 200))]
    print("\n=== СТАТИСТИКА 200 прогонов ===")
    print(f"Время до убийства Архаэля: медиана {fmt(statistics.median(totals))} | среднее {fmt(statistics.mean(totals))} | "
          f"P10 {fmt(q(0.10))} | P90 {fmt(q(0.90))} | мин {fmt(totals[0])} | макс {fmt(totals[-1])}")
    print(f"Уровень к Архаэлю: медиана {statistics.median(r['lvl'] for r in runs)} (всегда 5: {all(r['lvl']==5 for r in runs)})")
    print(f"Убийств треша: медиана {int(statistics.median(r['kills'] for r in runs))} (диапазон {min(r['kills'] for r in runs)}-{max(r['kills'] for r in runs)})")
    print(f"Смертей: медиана {int(statistics.median(r['deaths'] for r in runs))}")
    for b in ("mage", "hybrid", "phys", "baron", "arkh"):
        a = [r["attempts"].get(b, 0) for r in runs]
        print(f"Попыток {BOSS_NAMES[b]}: медиана {int(statistics.median(a))}, среднее {statistics.mean(a):.1f}, макс {max(a)}")
    print(f"Монет на финише: медиана {int(statistics.median(r['money'] for r in runs))}")
    print(f"Подробный прогон: {fmt(det['total'])}, смертей {det['deaths']}, убийств {det['kills']}")


if __name__ == "__main__":
    main()
