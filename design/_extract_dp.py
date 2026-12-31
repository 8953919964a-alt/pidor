import os

F = 'datapacks/eiv2/data/eiv2/function/'

def lines(name):
    with open(F + name, encoding='utf-8') as fh:
        return [l.rstrip('\n') for l in fh if l.strip()]

load = lines('main_load.mcfunction')
reset = lines('load_reset.mcfunction')
init = lines('player_init.mcfunction')
hud = lines('hud_side.mcfunction')

out_load = []
for l in load:
    if l.strip() == 'function eiv2:load_reset':
        out_load += reset
    elif l.startswith('function eiv2:'):
        print('SKIP function line:', l)
    else:
        out_load.append(l)

def jesc(s):
    return s.replace('\\', '\\\\').replace('"', '\\"')

def arr(name, items):
    body = ',\n'.join('        "' + jesc(x) + '"' for x in items)
    return '    public static final String[] %s = {\n%s\n    };\n' % (name, body)

java = ('package eiv2.spawn;\n\n'
        '/** СГЕНЕРИРОВАНО design/_extract_dp.py из функций удалённого датапака (v77): команды загрузки мира, '
        'инициализации игрока и сайдбар-трекера квестов. Не править вручную. */\n'
        'public class RpgData {\n'
        + arr('LOAD_CMDS', out_load) + '\n'
        + arr('INIT_CMDS', init) + '\n'
        + arr('HUD_SIDE_CMDS', hud)
        + '}\n')

p = 'mod/eiv2spawn/src/main/java/eiv2/spawn/RpgData.java'
open(p, 'w', encoding='utf-8').write(java)
print('written', p, 'load:', len(out_load), 'init:', len(init), 'hud:', len(hud))
