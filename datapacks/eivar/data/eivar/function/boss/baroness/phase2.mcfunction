tag @s add p2
fill -167 -19 -169 -167 -19 -143 minecraft:glowstone
fill -163 -19 -169 -163 -19 -143 minecraft:glowstone
fill -159 -19 -169 -159 -19 -143 minecraft:glowstone
fill -155 -19 -169 -155 -19 -143 minecraft:glowstone
fill -151 -19 -169 -151 -19 -143 minecraft:glowstone
fill -147 -19 -169 -147 -19 -143 minecraft:glowstone
attribute @s minecraft:attack_damage base set 52.8
attribute @s minecraft:movement_speed modifier add eivar:baroness_p2 0.15 add_multiplied_total
execute if score #baroness spin matches 1.. run function eivar:boss/baroness/spin_abort
title @a[distance=..30] title {"text":"Стадия 2","color":"dark_red","italic":false,"bold":true}
title @a[distance=..30] subtitle {"text":"Кровавая Баронесса открывает Красную комнату","color":"red","italic":false}
playsound minecraft:entity.wither.spawn hostile @a ~ ~ ~ 1 0.5
tellraw @a[distance=..30] ["",{"text":"Красная комната: урон +20%, скорость +15%, способности чаще, слуги сильнее!","color":"red","italic":false,"bold":true}]
tp @s -156 -30 -156
execute at @s run tp @a[distance=..60,gamemode=!spectator,gamemode=!creative] ~2 ~ ~
execute at @s run tp @e[tag=add_baroness] ~-3 ~ ~
particle minecraft:dust{color:[0.8,0.0,0.0],scale:2.0} ~ ~1 ~ 3 1 3 0 200 force
