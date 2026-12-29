# -*- coding: utf-8 -*-
"""
Симуляция прохождения локации 1 (datapack eiv2) соло-мечником.
Все числа взяты из gen_eiv2.py: NEEDTAB, MOBS/BOSSES (hp/arm/xp/money/resp),
предметы (dp/dm/crit/vamp/spd, броня), магазин, заточка (цена 10+15*enh,
шанс ENH_CHANCE, поломка при неудаче, star_b +12%), рецепты CREC, дроп-шансы.

Политика игрока: квесты по порядку, фарм лучших мобов зоны, цветы q2 на
узлах сбора (15 с/шт), заточка до +3 (t1) / +6..+7 (t2/t3) со star_b,
пити-ротация mage/hybrid/phys до 8 убийств каждого (лег-сет) + 3 осколка,
затем рейд. Бой: DPS = урон * фактор брони * скорость * (1+крит%) * KS,
KS=1.25 — поправка на промахи/бегание. Соло (без соседских 50%).
"""
import random

NEED = {1:200,2:500,3:1500,4:2800,5:4500,6:4300,7:1800,8:1800,9:1200,10:1800,11:1600}  # своя таблица e2, кап 12
ENH_CHANCE = [85, 78, 70, 60, 50, 42, 34, 26, 18, 12]
KS = 1.25

MOBS = {  # hp, arm, xp, money, lvl, elite?
    'vor':       dict(hp=22,  arm=0, xp=12,  money=5,  lvl=1, elite=False),
    'toplyak':   dict(hp=42,  arm=1, xp=18,  money=7,  lvl=2, elite=False),
    'reed':      dict(hp=30,  arm=0, xp=18,  money=5,  lvl=2, elite=False),
    'slime':     dict(hp=64,  arm=0, xp=26,  money=3,  lvl=3, elite=False),
    'boar':      dict(hp=56,  arm=2, xp=30,  money=7,  lvl=3, elite=False),
    'drowner':   dict(hp=60,  arm=1, xp=36,  money=9,  lvl=4, elite=False),
    'overseer':  dict(hp=150, arm=4, xp=30,  money=18, lvl=4, elite=True),
    'keeper':    dict(hp=120, arm=2, xp=40, money=22, lvl=5, elite=True),
    'shadow':    dict(hp=135, arm=3, xp=45, money=24, lvl=5, elite=True),
    'captain':   dict(hp=240, arm=5, xp=80, money=34, lvl=6, elite=True),
    'leviathan': dict(hp=420, arm=6, xp=120, money=45, lvl=7, elite=True),
}
BOSSES = {
    'mage':   dict(hp=1500, arm=18, xp=500, money=300,  lvl=6,  resp=300, leg='leg_boots', name='Хранитель Маяка'),
    'hybrid': dict(hp=1500, arm=8,  xp=650, money=400, lvl=7,  resp=300, leg='leg_chest', name='Страж Карьера'),
    'phys':   dict(hp=2145, arm=3,  xp=800, money=550, lvl=8,  resp=300, leg='leg_legs',  name='Громила Залива'),
    'baron':  dict(hp=3300, arm=10, xp=1400, money=1000, lvl=10, resp=600, leg='leg_helm',  name='Хозяйка Глубин'),
    'raid':   dict(hp=8250, arm=12, xp=2500, money=3000, lvl=12, resp=1200, leg=None, name='Архаэль, Утопший Бог'),
}
WEAPONS = {  # dp, dm (x10), crit, vamp, spd, имя
    'sword_t1':   dict(dp=50, dm=0,  crit=12, vamp=4,  spd=1.6, name='Прибрежный клинок'),
    'sword_t2l':  dict(dp=60, dm=0,  crit=22, vamp=4,  spd=1.6, name='Катана стража залива'),
    'sword_t2m':  dict(dp=40, dm=30, crit=10, vamp=12, spd=1.4, name='Двуруч глубин'),
    'sword_t3':   dict(dp=72, dm=0,  crit=14, vamp=14, spd=1.6, name='Клеймор шторма'),
    'sword_leg':  dict(dp=55, dm=23, crit=24, vamp=8,  spd=1.6, name='Парацесис Залива'),
    'sword_art':  dict(dp=86, dm=0,  crit=26, vamp=18, spd=1.6, name='Кисть Падшего'),
}
ARMOR = {  # par, marm, hp, имя
    'helm_t1':  dict(par=1, marm=2,  hp=2,  name='Прибрежный берет'),
    'chest_t1': dict(par=3, marm=3,  hp=4,  name='Прибрежный мундир'),
    'legs_t1':  dict(par=2, marm=3,  hp=3,  name='Прибрежные поножи'),
    'boots_t1': dict(par=1, marm=2,  hp=2,  name='Прибрежные боты'),
    'helm_t2p': dict(par=3, marm=0,  hp=4,  name='Морской армет'),
    'chest_t2p':dict(par=8, marm=1,  hp=8,  name='Морская кираса'),
    'legs_t2p': dict(par=6, marm=1,  hp=6,  name='Морские поножи'),
    'boots_t2p':dict(par=2, marm=2,  hp=3,  name='Морские сапоги'),
    'helm_t3':  dict(par=4, marm=2,  hp=6,  name='Корона шторма'),
    'chest_t3': dict(par=9, marm=5,  hp=12, name='Доспех рыцаря шторма'),
    'legs_t3':  dict(par=7, marm=4,  hp=9,  name='Поножи шторма'),
    'boots_t3': dict(par=3, marm=3,  hp=5,  name='Ботфорты шторма'),
    'leg_helm': dict(par=8, marm=16, hp=14, name='Корона Бездны'),
    'leg_chest':dict(par=14,marm=14, hp=20, name='Нагрудник Стража'),
    'leg_legs': dict(par=16,marm=6,  hp=16, name='Поножи Колосса'),
    'leg_boots':dict(par=4, marm=12, hp=10, name='Боты Хранителя'),
}
REC_COST = {
    'sword_t1':   {'lake_iron': 4, 'flower_essence': 2},
    'living_gold':{'lake_iron': 2, 'flower_essence': 1, 'candle': 1},
    'sword_t2l':  {'lake_iron': 6, 'flower_essence': 3, 'living_gold': 1},
    'sword_t3':   {'living_gold': 2, 'alloy': 1, 'flower_essence': 2},
    'chest_t2p':  {'lake_iron': 6, 'flower_essence': 3, 'living_gold': 2},
    'helm_t2p':   {'lake_iron': 5, 'flower_essence': 2, 'living_gold': 1},
    'legs_t2p':   {'lake_iron': 5, 'flower_essence': 2, 'living_gold': 1},
    'boots_t2p':  {'lake_iron': 5, 'flower_essence': 2, 'living_gold': 1},
    'chest_t3':   {'living_gold': 2, 'alloy': 1, 'flower_essence': 1},
}
REC_GATED = {'living_gold', 'sword_t2l', 'sword_t3', 'chest_t2p', 'helm_t2p', 'legs_t2p', 'boots_t2p', 'chest_t3'}
WHITE_COMMON = {'lake_ore': .14, 'bay_flower': .12, 'lake_iron': .05, 'flower_essence': .04, 'star_s': .06}
ELITE_COMMON = {'lake_ore': .20, 'bay_flower': .18, 'lake_iron': .08, 'flower_essence': .07,
                'candle': .02, 'pearl': .025, 'star_s': .20, 'star_b': .04}
BOSS_COMMON = {'star_b': .25, 'alloy': .18, 'candle': .10, 'pearl': .10, 'shard': .30}
TYPE_DROPS = {  # предмет -> шанс (с моба/босса)
    'drowner':   [('sword_t2l', .004), ('rec_living_gold', .008)],
    'overseer':  [('sword_t2l', .015), ('rec_sword_t2l', .015), ('helm_t2p', .015), ('rec_helm_t2p', .015)],
    'keeper':    [('rec_living_gold', .02), ('shard', .008)],
    'shadow':    [('rec_living_gold', .015)],
    'captain':   [('legs_t2p', .015), ('rec_legs_t2p', .015), ('rec_sword_t3', .006), ('rec_chest_t3', .006)],
    'leviathan': [('chest_t2p', .015), ('rec_chest_t2p', .015), ('alloy', .01), ('living_gold', .01)],
    'mage':      [('leg_boots', .008), ('rec_living_gold', .11)],
    'hybrid':    [('sword_t3', .035), ('rec_chest_t3', .02), ('leg_chest', .008)],
    'phys':      [('leg_legs', .008)],
    'baron':     [('sword_leg', .01), ('rec_sword_t3', .02), ('leg_helm', .008), ('star_b', .15)],
}
BOSS_WEAPONS_COMMON = [('sword_t2l', .003), ('sword_t2m', .003), ('sword_t3', .0006)]


def armor_factor(arm):
    return 1 - min(20, 0.6 * arm) / 25.0


def enh_stats(wid, enh):
    w = WEAPONS[wid]
    f = 1 + 0.12 * enh
    return round(w['dp'] * f), round(w['dm'] * f), w['crit'] + enh // 3, w['vamp'] + enh // 3, w['spd']


def dps(wid, enh, arm):
    if wid is None:
        return 2.5
    dp, dm, crit, vamp, spd = enh_stats(wid, enh)
    hit = (dp + dm) / 10.0
    return hit * armor_factor(arm) * spd * (1 + crit / 100.0)


def slot_of(iid):
    if iid.startswith('leg_'):
        return iid[4:]
    return iid.split('_')[0]


class Player:
    def __init__(self, seed):
        self.rnd = random.Random(seed)
        self.t = 0.0
        self.lvl = 1
        self.xp = 0
        self.money = 50
        self.mats = {k: 0 for k in ['lake_ore', 'bay_flower', 'lake_iron', 'flower_essence', 'star_s', 'star_b',
                                    'candle', 'pearl', 'alloy', 'living_gold', 'shard']}
        self.recipes = set()
        self.inv = {}          # выпавшее оружие/броня (ещё не надето)
        self.weapon = None     # (id, enh)
        self.armor = {}        # слот -> id
        self.kills = {}
        self.boss_kills = {k: 0 for k in BOSSES}
        self.ready = {k: 0.0 for k in BOSSES}
        self.breaks = 0
        self.boss_first = set()
        self.lvl_at_boss = {}
        self.total_xp = 0
        self.xp_at_boss = {}
        self.potions = 0
        self.waited = 0.0
        self.log = []
        self.marks = {}
        self.lvl12_time = None

    # ---------- базовая механика ----------
    def say(self, msg):
        self.log.append('[%s] %s' % (fmt_t(self.t), msg))

    def gain_xp(self, n):
        self.total_xp += n
        self.xp += n
        while self.lvl < 12 and self.xp >= NEED[self.lvl]:
            self.xp -= NEED[self.lvl]
            self.lvl += 1
            self.say('уровень %d! (HP базы %d)' % (self.lvl, 20 + 4 * (self.lvl - 1)))
            if self.lvl == 12 and self.lvl12_time is None:
                self.lvl12_time = self.t

    def buy(self, item, price):
        self.money -= price
        self.t += 25
        if item == 'potion_hp':
            self.potions += 1
        else:
            self.mats[item] += 1

    def cur_dps(self, arm):
        if self.weapon:
            return dps(self.weapon[0], self.weapon[1], arm)
        return 2.5

    def equip_weapon(self, wid, enh=0, from_inv=True):
        self.weapon = (wid, enh)

    def try_equip_armor(self, iid):
        if iid not in ARMOR:
            return
        slot = slot_of(iid)
        cur = self.armor.get(slot)
        def score(x):
            a = ARMOR[x]
            return a['par'] + a['marm'] + a['hp'] * 0.5
        if cur is None or score(iid) > score(cur):
            if cur:
                self.inv[cur] = self.inv.get(cur, 0) + 1
            self.armor[slot] = iid
        else:
            self.inv[iid] = self.inv.get(iid, 0) + 1

    def give_item(self, iid):
        if iid.startswith('rec_'):
            self.recipes.add(iid)
            self.say('выучен рецепт: %s' % iid)
        elif iid in WEAPONS:
            self.inv[iid] = self.inv.get(iid, 0) + 1
            self.say('дроп оружия: %s' % WEAPONS[iid]['name'])
        elif iid in ARMOR:
            self.try_equip_armor(iid)
        elif iid in self.mats:
            self.mats[iid] += 1
        else:
            self.inv[iid] = self.inv.get(iid, 0) + 1

    def can_craft(self, result):
        if result in REC_GATED and ('rec_' + result) not in self.recipes:
            return False
        return all(self.mats.get(k, 0) >= v for k, v in REC_COST[result].items())

    def craft(self, result):
        for k, v in REC_COST[result].items():
            self.mats[k] -= v
        self.t += 20  # дойти до Рема
        self.say('скрафчено: %s' % result)
        if result in WEAPONS:
            self.inv[result] = self.inv.get(result, 0) + 1
        elif result in ARMOR:
            self.try_equip_armor(result)
        else:
            self.mats[result] += 1

    def ensure_living_gold(self, n, farm_key='keeper'):
        guard = 0
        while self.mats['living_gold'] < n and guard < 300:
            guard += 1
            if self.can_craft('living_gold'):
                self.craft('living_gold')
            else:
                self.kill_mob(farm_key)

    def ensure_any_weapon(self):
        guard = 0
        while not self.weapon and guard < 3000:
            guard += 1
            # лучшее из рюкзака
            cands = [w for w in self.inv if w in WEAPONS and self.inv[w] > 0]
            if cands:
                best = max(cands, key=lambda w: dps(w, 0, 8))
                self.inv[best] -= 1
                self.equip_weapon(best, 0)
                self.say('взято из рюкзака: %s' % WEAPONS[best]['name'])
                break
            if self.can_craft('sword_t1'):
                self.craft('sword_t1')
                if self.inv.get('sword_t1', 0) > 0:
                    self.inv['sword_t1'] -= 1
                    self.equip_weapon('sword_t1', 0)
                continue
            # голыми руками по вору (2.5 DPS), без рекурсии в kill_mob
            m = MOBS['vor']
            self.t += m['hp'] / 2.5 * KS + 5
            self.kills['vor'] = self.kills.get('vor', 0) + 1
            self.gain_xp(m['xp'])
            self.money += m['money']
            self.roll_drops('vor', WHITE_COMMON)
        return self.weapon is not None

    def fallback_weapon(self, wid):
        """После серии поломок: перекрафтить целевое оружие и скромно заточить до +3."""
        if self.inv.get(wid, 0) > 0:
            self.inv[wid] -= 1
            self.equip_weapon(wid, 0)
            return
        if wid == 'sword_t2l':
            self.ensure_living_gold(1, 'keeper')
        elif wid == 'sword_t3':
            self.ensure_living_gold(2, 'keeper')
        if self.can_craft(wid):
            self.craft(wid)
            if self.inv.get(wid, 0) > 0:
                self.inv[wid] -= 1
                self.equip_weapon(wid, 0)
                self.enhance_to(3, star_b_from=99)
                if not self.weapon:
                    self.ensure_any_weapon()
                return
        self.ensure_any_weapon()

    def enhance_to(self, target, star_b_from=4):
        """True если достигнут target. При поломке оружие -> None."""
        while self.weapon and self.weapon[1] < target:
            wid, enh = self.weapon
            cost = 10 + 15 * enh
            star = None
            if enh >= star_b_from and self.mats['star_b'] > 0:
                star = 'star_b'
            elif self.mats['star_s'] > 0:
                star = 'star_s'
            elif self.mats['star_b'] > 0:
                star = 'star_b'
            if star is None:
                if enh >= star_b_from and self.money >= 250:
                    self.buy('star_b', 250); star = 'star_b'
                elif self.money >= 60:
                    self.buy('star_s', 60); star = 'star_s'
                elif self.money >= 250:
                    self.buy('star_b', 250); star = 'star_b'
                else:
                    self.say('нет звезды на заточку %s +%d' % (wid, enh))
                    return False
            if self.money < cost:
                self.say('мало монет на заточку (нужно %d)' % cost)
                return False
            self.money -= cost
            self.mats[star] -= 1
            self.t += 5
            bonus = 12 if star == 'star_b' else 0
            if self.rnd.randint(1, 100) - bonus <= ENH_CHANCE[enh]:
                self.weapon = (wid, enh + 1)
                self.say('заточка %s +%d OK (-%d монет, %s)' % (wid, enh + 1, cost, star))
            else:
                self.say('💥 %s СЛОМАЛСЯ на +%d (-%d монет, звезда сгорела)' % (wid, enh, cost))
                self.weapon = None
                self.breaks += 1
                return False
        return self.weapon is not None and self.weapon[1] >= target

    def drive_weapon(self, wid, target_enh, farm_key, max_rounds=40, max_breaks=2, star_b_from=4):
        """Добыть wid (дроп/крафт), надеть и заточить до target_enh, чиня поломки (не больше max_breaks)."""
        breaks0 = self.breaks
        miss = 0
        for _ in range(max_rounds):
            if self.breaks - breaks0 > max_breaks:
                self.say('сдаёмся: %s ломался %d раз — фолбэк на перекрафт +%s' % (wid, max_breaks + 1, '3'))
                self.fallback_weapon(wid)
                return False
            if not self.weapon or self.weapon[0] != wid:
                if self.inv.get(wid, 0) > 0:
                    self.inv[wid] -= 1
                    self.equip_weapon(wid, 0)
                else:
                    if wid == 'sword_t2l':
                        self.ensure_living_gold(1, 'keeper')
                    elif wid == 'sword_t3':
                        self.ensure_living_gold(2, 'keeper')
                    if self.can_craft(wid):
                        self.craft(wid)
                        if self.inv.get(wid, 0) > 0:
                            self.inv[wid] -= 1
                            self.equip_weapon(wid, 0)
                        else:
                            continue
                    else:
                        miss += 1
                        if miss > 6:
                            self.say('не добыл %s за 6 попыток — фолбэк' % wid)
                            self.fallback_weapon(wid)
                            return False
                        self.ensure_any_weapon()
                        for _i in range(8):
                            self.kill_mob(farm_key)
                        continue
            if self.weapon and self.weapon[0] == wid:
                if self.enhance_to(target_enh, star_b_from=star_b_from):
                    return True
                if self.weapon is None:
                    continue  # сломался — добываем заново
                # не хватило монет/звезды — фармим
                for _i in range(8):
                    self.kill_mob(farm_key)
                continue
        self.ensure_any_weapon()
        return False

    # ---------- убийства и дроп ----------
    def roll_drops(self, key, common):
        for item, ch in common.items():
            if self.rnd.random() < ch:
                self.mats[item] += 1
        for item, ch in TYPE_DROPS.get(key, []):
            if self.rnd.random() < ch:
                if item == 'shard':
                    self.mats['shard'] += 1
                elif item in ('alloy', 'living_gold'):
                    self.mats[item] += 1
                else:
                    self.give_item(item)

    def kill_mob(self, key):
        m = MOBS[key]
        self.ensure_any_weapon()
        fight = m['hp'] / self.cur_dps(m['arm']) * KS
        self.t += fight + (8 if m['elite'] else 5)
        self.kills[key] = self.kills.get(key, 0) + 1
        self.gain_xp(m['xp'])
        self.money += m['money']
        common = ELITE_COMMON if m['elite'] else WHITE_COMMON
        self.roll_drops(key, common)

    def kill_boss(self, key):
        b = BOSSES[key]
        self.ensure_any_weapon()
        if self.t < self.ready[key]:
            wait = self.ready[key] - self.t
            self.waited += wait
            self.t = self.ready[key]
        fight = b['hp'] / self.cur_dps(b['arm']) * KS
        self.t += fight + 15
        self.ready[key] = self.t + b['resp']
        if key not in self.lvl_at_boss:
            self.lvl_at_boss[key] = self.lvl
            self.xp_at_boss[key] = self.total_xp
        self.boss_kills[key] += 1
        self.kills[key] = self.kills.get(key, 0) + 1
        first = key not in self.boss_first
        self.boss_first.add(key)
        self.gain_xp(b['xp'] if first else b['xp'] // 5)
        self.money += b['money'] if first else b['money'] // 3
        self.roll_drops(key, BOSS_COMMON)
        if self.rnd.random() < 0.65:
            self.mats['star_s'] += self.rnd.randint(2, 4)
        for w, ch in BOSS_WEAPONS_COMMON:
            if self.rnd.random() < ch:
                self.give_item(w)
        if b['leg'] and self.boss_kills[key] % 8 == 0:
            self.say('🎁 ПИТИ %s: %s' % (b['name'], ARMOR[b['leg']]['name']))
            self.try_equip_armor(b['leg'])
        return fight

    def top_up_potions(self, n):
        while self.potions < n and self.money >= 12:
            self.buy('potion_hp', 12)

    # ---------- прохождение ----------
    def mark(self, name):
        self.marks[name] = self.t
        self.say('=== %s (всего %s) ===' % (name, fmt_t(self.t)))

    def run(self, mode='full'):
        # старт: q1 (+10 xp), класс мечнит (+30 xp, +20 монет, меч t1 + кожаный сет)
        self.t += 60
        self.gain_xp(10)
        self.gain_xp(30)
        self.money += 20
        self.weapon = ('sword_t1', 0)
        for slot, iid in [('helm', 'helm_t1'), ('chest', 'chest_t1'), ('legs', 'legs_t1'), ('boots', 'boots_t1')]:
            self.armor[slot] = iid
        self.say('класс Мечник: Прибрежный клинок + кожаный сет t1')
        self.mark('старт/класс')

        # q2: 8 цветков залива на узлах сбора (15 с каждый)
        while self.mats['bay_flower'] < 8:
            self.t += 15
            self.mats['bay_flower'] += 1
        self.mats['bay_flower'] -= 8
        self.gain_xp(150); self.money += 60; self.mats['star_s'] += 1
        self.mark('q2 цветы x8 сданы')

        # q3: 10 белых (лучший xp/время — утопленник xp36)
        for _ in range(10):
            self.kill_mob('drowner')
        self.gain_xp(250); self.money += 100; self.mats['star_s'] += 1
        self.mark('q3 белые x10 сданы')

        # заточка t1 до +3 (рекрафт при поломке — рецепт свободный)
        self.drive_weapon('sword_t1', 3, 'drowner', max_breaks=4)
        self.mark('меч t1 заточен до +%s' % (self.weapon[1] if self.weapon else '?'))

        # элита x3 + охота за мечом t2l (дроп/рецепт overseer по 1.5%)
        elite_done = False
        rounds = 0
        while rounds < 400:
            rounds += 1
            key = 'keeper' if rounds % 3 == 0 else 'overseer'
            self.kill_mob(key)
            if not elite_done and sum(self.kills.get(k, 0) for k, v in MOBS.items() if v['elite']) >= 3:
                elite_done = True
                self.gain_xp(400); self.money += 150; self.mats['star_b'] += 1
                self.mark('q4 элита x3 сдана')
            if 'rec_sword_t2l' in self.recipes:
                break
            if 'rec_sword_t2l' in self.recipes and 'rec_living_gold' in self.recipes and self.can_craft('living_gold'):
                self.craft('living_gold')
        self.mark('меч t2l добыт (дроп/крафт), убийств элиты: %d' % rounds)

        # надеть t2l и заточить до +6
        self.drive_weapon('sword_t2l', 5 if 'rec_sword_t2l' in self.recipes else 3, 'overseer', max_breaks=6, star_b_from=2 if 'rec_sword_t2l' in self.recipes else 99)
        self.mark('меч t2l заточен до +%s' % (self.weapon[1] if self.weapon else '?'))

        # q5: три босса + q6: Хозяйка Глубин
        for b in ['mage', 'hybrid', 'phys']:
            self.top_up_potions(5)
            f = self.kill_boss(b)
            self.say('убит %s за %.0f с боя' % (BOSSES[b]['name'], f))
        self.gain_xp(500); self.money += 300; self.mats['star_b'] += 1
        self.mark('q5 три босса сданы')
        self.top_up_potions(8)
        f = self.kill_boss('baron')
        self.say('убита Хозяйка Глубин за %.0f с боя' % f)
        self.gain_xp(900); self.money += 600; self.mats['star_b'] += 2
        self.mark('q6 Хозяйка Глубин сдана, врата открываются за 3 осколка')

        # ротация боссов: осколки (+ пити-лег сет в полном режиме)
        guard = 0
        while guard < 400:
            guard += 1
            if self.mats['shard'] >= 3 and (mode == 'fast' or all(self.boss_kills[b] >= 8 for b in ['mage', 'hybrid', 'phys'])):
                break
            b = min(['mage', 'hybrid', 'phys'], key=lambda x: self.boss_kills[x])
            self.top_up_potions(6)
            self.kill_boss(b)
            if self.inv.get('sword_t3', 0) > 0 and (not self.weapon or self.weapon[0] != 'sword_t3'):
                self.drive_weapon('sword_t3', 5, 'captain', max_breaks=4, star_b_from=2)
                if not self.weapon or self.weapon[0] != 'sword_t3':
                    self.drive_weapon('sword_t2l', 5 if 'rec_sword_t2l' in self.recipes else 3, 'overseer', max_breaks=6, star_b_from=2 if 'rec_sword_t2l' in self.recipes else 99)
                self.mark('переход на меч t3 +%s' % (self.weapon[1] if self.weapon else '?'))
        self.mark('ротация готова (%s): осколки %d, пити mage/hybrid/phys = %s' % (
            mode, self.mats['shard'], [self.boss_kills[b] for b in ['mage', 'hybrid', 'phys']]))

        # рейд-гейт: 3 осколка, зелья, Архаэль
        self.mats['shard'] -= 3
        self.top_up_potions(15)
        self.say('Врата в Бездну: 3 осколка отданы. Бой с Архаэлем!')
        raid_fight = self.kill_boss('raid')
        self.say('🏆 Архаэль убит! Бой длился %.0f с (%.1f мин)' % (raid_fight, raid_fight / 60))
        self.mark('ФИНАЛ: Архаэль убит')
        return raid_fight


def fmt_t(sec):
    sec = int(round(sec))
    h, r = divmod(sec, 3600)
    m, s = divmod(r, 60)
    return '%d:%02d:%02d' % (h, m, s)


def fmt_short(sec):
    return '%.2f ч' % (sec / 3600.0)


def summarize(p, raid_fight):
    wid, enh = p.weapon if p.weapon else ('нет', 0)
    w = WEAPONS.get(wid)
    lines = []
    lines.append('ИТОГО ПРОХОЖДЕНИЕ: %s (%.0f сек)' % (fmt_short(p.t), p.t))
    lines.append('Уровень: %d (%s), опыта сверх порога: %d' % (p.lvl, ('12-й получен в '+fmt_t(p.lvl12_time)) if p.lvl12_time else '12-й не достигнут', p.xp))
    if w:
        dp, dm, crit, vamp, spd = enh_stats(wid, enh)
        lines.append('Оружие: %s +%d — физ %s, маг %s, крит %d%%, вамп %d%%, скорость %s' % (
            w['name'], enh, dp / 10, dm / 10, crit, vamp, spd))
    else:
        lines.append('Оружие: СЛОМАНО в финале')
    par = sum(ARMOR[i]['par'] for i in p.armor.values())
    marm = sum(ARMOR[i]['marm'] for i in p.armor.values())
    hp_b = sum(ARMOR[i]['hp'] for i in p.armor.values())
    lines.append('Броня: ' + ', '.join('%s (%s)' % (ARMOR[i]['name'], slot) for slot, i in sorted(p.armor.items())))
    lines.append('Итог брони: физ %d, маг %d, +HP от шмота %d; макс. HP персонажа ~%d' % (
        par, marm, hp_b, 20 + 4 * (p.lvl - 1) + hp_b))
    lines.append('Монет осталось: %d; зелий: %d; поломок при заточке: %d' % (p.money, p.potions, p.breaks))
    lines.append('Уровни игрока в боях: ' + ', '.join('%s ур.%s (босс ур.%d)' % (BOSSES[k]['name'], p.lvl_at_boss.get(k, '?'), BOSSES[k]['lvl']) for k in ['mage', 'hybrid', 'phys', 'baron', 'raid']))
    lines.append('XP накоплено к боям: ' + ', '.join('%s=%d' % (BOSSES[k]['name'], p.xp_at_boss.get(k, 0)) for k in ['mage', 'hybrid', 'phys', 'baron', 'raid']) + '; всего %d' % p.total_xp)
    lines.append('Убийств боссов: ' + ', '.join('%s=%d' % (BOSSES[k]['name'], p.boss_kills[k]) for k in ['mage', 'hybrid', 'phys', 'baron', 'raid']))
    tot_mob = sum(v for k, v in p.kills.items() if k in MOBS)
    lines.append('Убийств мобов (белые+элита): %d; ожидание респавнов боссов: %s' % (tot_mob, fmt_t(p.waited)))
    lines.append('Бой с Архаэлем: %.0f с (%.1f мин) при DPS %.1f по броне 12' % (
        raid_fight, raid_fight / 60, p.cur_dps(12)))
    mats_left = {k: v for k, v in p.mats.items() if v > 0}
    lines.append('Материалы на конец: %s' % mats_left)
    lines.append('Рецепты выучены: %s' % sorted(p.recipes))
    return lines


def expected_block():
    out = []
    out.append('')
    out.append('--- Ожидаемые значения (детерминированно) ---')
    out.append('Меч t2l с надзирателя: дроп 1.5%% + рецепт 1.5%% -> ~%d убийств' % round(1 / 0.03))
    out.append('Меч t3 дропом со Стража Карьера (3.5%%) -> ~%d убийств hybrid; соло-кемп: цикл ~360 с -> ~%.1f ч' % (
        round(1 / 0.035), (1 / 0.035) * 360 / 3600))
    out.append('Рецепт rec_sword_t3 с Хозяйки Глубин (2%%) -> ~%d убийств baron; респавн 600 с -> ~%.1f ч кемпа' % (
        round(1 / 0.02), (1 / 0.02) * 660 / 3600))
    p610 = 1.0
    for c in ENH_CHANCE[6:]:
        p610 *= c / 100.0
    p610b = 1.0
    for c in ENH_CHANCE[6:]:
        p610b *= min(100, c + 12) / 100.0
    out.append('Заточка +6 -> +10 без поломки: %.3f%% (со старшей звездой +12%%: %.2f%%) — практически недостижимо, потолок +6/+7' % (
        p610 * 100, p610b * 100))
    out.append('XP до 12 уровня: %d; квесты дают %d; боссы по квесту до Хозяйки: %d' % (
        sum(NEED[i] for i in range(1, 12)), 2240, 500 + 650 + 800 + 1400))
    return out


def main():
    allres = {}
    for mode in ['fast', 'full']:
        res = []
        for seed in [1, 2, 3, 4, 5]:
            p = Player(seed)
            rf = p.run(mode)
            res.append((p.t, seed, p, rf))
            print('%s seed=%d total=%.2fч lvl=%d weapon=%s+%s raid=%.0fs breaks=%d' % (
                mode, seed, p.t / 3600, p.lvl, p.weapon[0] if p.weapon else None,
                p.weapon[1] if p.weapon else '-', rf, p.breaks))
        res.sort(key=lambda x: x[0])
        allres[mode] = res
        print('%s МЕДИАНА: %.2f ч (мин %.2f, макс %.2f)' % (
            mode, res[len(res) // 2][0] / 3600, res[0][0] / 3600, res[-1][0] / 3600))

    out = []
    out.append('СИМУЛЯЦИЯ ЛОКАЦИИ 1 (eiv2): соло-мечник от старта до убийства Архаэля')
    out.append('Метод: скриптовая политика игрока, 5 случайных прогонов на сценарий, числа из gen_eiv2.py.')
    out.append('Допущения: KS=1.25 к времени боёв; travel whites +5с/elite +8с/boss +15с; цветы q2 — узлы сбора 15с/шт; соло.')
    out.append('Сценарий FAST: рейд сразу после 3 осколков (без пити-гриндa). Сценарий FULL: сначала пити-лег сет (8 убийств mage/hybrid/phys).')
    out.append('')
    for mode in ['fast', 'full']:
        res = allres[mode]
        med = res[len(res) // 2]
        out.append('СЦЕНАРИЙ %s — медиана %s (диапазон прогонов %s..%s):' % (
            mode.upper(), fmt_short(med[0]), fmt_short(res[0][0]), fmt_short(res[-1][0])))
        for t, seed, p, rf in sorted(res, key=lambda x: x[1]):
            w = ('%s +%d' % (WEAPONS[p.weapon[0]]['name'], p.weapon[1])) if p.weapon else 'сломан'
            out.append(' seed=%d: %s | ур.%d | %s | поломок %d | монеты %d | бой с Архаэлем %.1f мин' % (
                seed, fmt_short(t), p.lvl, w, p.breaks, p.money, rf / 60))
        out.append(' ИТОГ МЕДИАНЫ (%s, seed=%d):' % (mode, med[1]))
        out += [' ' + l for l in summarize(med[2], med[3])]
        out.append('')
    p = allres['full'][len(allres['full']) // 2][2]
    out.append('ДЕТАЛЬНЫЙ ЛОГ МЕДИАННОГО FULL ПРОГОНА (seed=%d):' % allres['full'][len(allres['full']) // 2][1])
    out += p.log
    out += expected_block()
    txt = '\n'.join(out)
    open('design/sim_loc1_results.txt', 'w', encoding='utf-8').write(txt)
    print('written design/sim_loc1_results.txt')


if __name__ == '__main__':
    main()
