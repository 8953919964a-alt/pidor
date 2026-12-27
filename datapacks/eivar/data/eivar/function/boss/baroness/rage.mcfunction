tag @s add rage
attribute @s minecraft:attack_damage base set 104.4
attribute @s minecraft:movement_speed modifier remove eivar:baroness_p2
attribute @s minecraft:movement_speed modifier add eivar:baroness_rage 1.0 add_multiplied_total
tellraw @a[distance=..30] ["",{"text":"☠ Кровавая Баронесса впадает в МЕГА-ЯРОСТЬ! Урон и скорость резко выросли до самой смерти!","color":"red","italic":false,"bold":true}]
title @a[distance=..30] actionbar {"text":"☠ МЕГА-ЯРОСТЬ Баронессы!","color":"red","italic":false,"bold":true}
playsound minecraft:entity.wither.spawn hostile @a ~ ~ ~ 1 0.7
particle minecraft:flame ~ ~2 ~ 1.5 1.5 1.5 0.05 80 force
