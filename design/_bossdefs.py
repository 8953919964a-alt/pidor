import re

def snbt(mat, iid, tier, dp, dm, crit, vamp, cmd, name, kindline, statline):
    col = 'red' if dp else 'light_purple'
    lore = ['{\\"text\\":\\"' + kindline + '\\",\\"color\\":\\"gray\\",\\"italic\\":false}',
            '{\\"text\\":\\"\\",\\"color\\":\\"gray\\",\\"italic\\":false}',
            '{\\"text\\":\\"' + statline + '\\",\\"color\\":\\"' + col + '\\",\\"italic\\":false}',
            '{\\"text\\":\\"💥 Крит: ' + str(crit) + '%\\",\\"color\\":\\"yellow\\",\\"italic\\":false}',
            '{\\"text\\":\\"🩸 Вампиризм: ' + str(vamp) + '%\\",\\"color\\":\\"dark_red\\",\\"italic\\":false}']
    return ('minecraft:' + mat + '[minecraft:custom_data={\\"e2_item\\":\\"' + iid + '\\",\\"e2_tier\\":' + str(tier) +
            ',\\"e2_enh\\":0,\\"e2_dp\\":' + str(dp) + ',\\"e2_dm\\":' + str(dm) + ',\\"e2_crit\\":' + str(crit) +
            ',\\"e2_vamp\\":' + str(vamp) + ',\\"e2_tag\\":0,\\"e2_par\\":0,\\"e2_marm\\":0,\\"e2_res\\":0,\\"e2_hp\\":0},'
            'minecraft:custom_model_data={\\"floats\\":[' + ('%.1f' % cmd) + 'f]},'
            'minecraft:custom_name=\'{\\"text\\":\\"' + name + '\\",\\"color\\":\\"light_purple\\",\\"italic\\":false}\','
            'minecraft:lore=[' + ','.join(lore) + '],minecraft:unbreakable={}] 1')

SWORD = snbt('netherite_sword', 'sword_abyss', 4, 100, 0, 16, 16, 2080.0, 'Клинок Бездны', 'Меч • Мечник', '⚔ Физ. урон: 10')
AXE = snbt('netherite_axe', 'axe_abyss', 4, 102, 0, 12, 20, 2081.0, 'Секира Бездны', 'Топор • Танк', '⚔ Физ. урон: 10.2')
STAFF = snbt('blaze_rod', 'staff_abyss', 4, 0, 92, 14, 16, 2082.0, 'Посох Бездны', 'Посох • Маг', '✦ Маг. урон: 9.2')

P = 'mod/eiv2spawn/src/main/java/eiv2/spawn/BossManager.java'
s = open(P, encoding='utf-8').read()

# pity-строка Архаэля (эссенция) — для Сердца Бездны
m = re.search(r'new Def\("raid".*?,\s*("(?:[^"\\]|\\.)*")\)', s, re.S)
assert m, 'raid def not found'
ESSENCE = m.group(1)

defs = [
    ('storm', 'breeze', 'Владыка Штормов', 'Вулканические пустоши · восток', 26, 6, 430, 8, 6, '0.30', '1.2', 900, 680, 2600, 32, 11, 1330, 72, 90, '"' + SWORD + '"'),
    ('colossus', 'creaking', 'Морозный колосс', 'Мёрзлые земли · север', 27, 7, 580, 11, 9, '0.24', '1.6', 900, 840, 3400, 64, 11, 960, 70, 480, '"' + AXE + '"'),
    ('broodmother', 'shulker', 'Матерь Панцирей', 'Глубокие топи · юг', 28, 8, 650, 7, 7, '0.20', '1.3', 1200, 1060, 4400, 128, 11, 990, 66, -300, '"' + STAFF + '"'),
    ('nightlord', 'phantom', 'Повелитель Ночи', 'Разбойничьи дороги · запад', 29, 8, 720, 13, 6, '0.34', '1.4', 1200, 1250, 5400, 256, 11, 660, 70, 120, '"' + SWORD + '"'),
    ('abyss', 'ghast', 'Сердце Бездны', 'Дальний юго-восток · Врата Бездны', 30, 9, 950, 11, 8, '0.26', '1.6', 1800, 1600, 8000, 512, 0, 1340, 70, -300, ESSENCE),
]
lines = []
for d in defs:
    args = ', '.join('"' + str(x) + '"' if isinstance(x, str) and not x.startswith('"') else str(x) for x in d)
    lines.append('            new Def(' + args + '),')
block = '\n'.join(lines) + '\n'

i = s.index('private static final Def[] DEFS')
j = s.index('\n    };\n', i)
s = s[:j + 1] + block + s[j + 1:]

# ARTIFACT_BIT сдвинулся 22 -> 25 (новые рецепты Бездны в RECBITS генератора)
assert s.count('(1 << 22)') == 2
s = s.replace('(1 << 22)', '(1 << 25)')

# подсказка forceSpawn
s = s.replace('(mage/hybrid/phys/baron/raid)', '(mage/hybrid/phys/baron/raid/storm/colossus/broodmother/nightlord/abyss)')

open(P, 'w', encoding='utf-8').write(s)
print('DEFS inserted; new Def count =', s.count('new Def('))
print('bit25:', s.count('(1 << 25)'))
