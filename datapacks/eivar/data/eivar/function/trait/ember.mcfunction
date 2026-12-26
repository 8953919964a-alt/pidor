scoreboard players set @s abcd 9
execute if entity @s[tag=elite] run scoreboard players set @s abcd 6
title @a[distance=..16] actionbar {"text":"Огненная вспышка","color":"light_purple","italic":false}
particle minecraft:flame ~ ~1 ~ 2 0.5 2 0.05 60
execute store result storage eivar:tmp a float 0.05 run attribute @s minecraft:attack_damage get 10
function eivar:trait/hurt with storage eivar:tmp
