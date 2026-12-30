scoreboard players operation #pw e2_tmp = #appl e2_tmp
scoreboard players operation #pw e2_tmp /= #c10 e2_tmp
scoreboard players operation #pf e2_tmp = #appl e2_tmp
scoreboard players operation #pf e2_tmp %= #c10 e2_tmp
execute store result storage e2:tmppop w int 1 run scoreboard players get #pw e2_tmp
execute store result storage e2:tmppop f int 1 run scoreboard players get #pf e2_tmp
execute store result storage e2:tmppop off float 0.1 run random value -5..5
execute at @a[tag=e2_atk,limit=1] run function eiv2:combat_popup_h with storage e2:tmppop
particle minecraft:heart ~ ~1.9 ~ 0.3 0.2 0.3 0 1
