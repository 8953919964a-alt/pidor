scoreboard players set @s abcd 9
execute if entity @s[tag=elite] run scoreboard players set @s abcd 6
title @a[distance=..16] actionbar {"text":"Вихрь","color":"light_purple","italic":false}
particle minecraft:sweep_attack ~ ~1 ~ 1.2 0.3 1.2 0 8
execute store result storage eivar:tmp a float 0.05 run attribute @s minecraft:attack_damage get 10
function eivar:trait/hurt with storage eivar:tmp
