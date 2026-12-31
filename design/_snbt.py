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

print('SWORD:', snbt('netherite_sword', 'sword_abyss', 4, 100, 0, 16, 16, 2080.0, 'Клинок Бездны', 'Меч • Мечник', '⚔ Физ. урон: 10'))
print('AXE:', snbt('netherite_axe', 'axe_abyss', 4, 102, 0, 12, 20, 2081.0, 'Секира Бездны', 'Топор • Танк', '⚔ Физ. урон: 10.2'))
print('STAFF:', snbt('blaze_rod', 'staff_abyss', 4, 0, 92, 14, 16, 2082.0, 'Посох Бездны', 'Посох • Маг', '✦ Маг. урон: 9.2'))
