scoreboard players operation #bd e2_tmp = #wdp e2_tmp
scoreboard players operation #bd e2_tmp += #wdm e2_tmp
scoreboard players operation #bd e2_tmp /= #c2 e2_tmp
execute store result storage e2:tmpdmg amt double 0.1 run scoreboard players get #bd e2_tmp
function eiv2:combat_bonus_dmg with storage e2:tmpdmg
