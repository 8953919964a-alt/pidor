scoreboard players set @s abcd 9
execute if entity @s[tag=elite] run scoreboard players set @s abcd 6
title @a[distance=..16] actionbar {"text":"Щит стража","color":"light_purple","italic":false}
effect give @s minecraft:resistance 4 1
particle minecraft:end_rod ~ ~1 ~ 0.4 0.8 0.4 0.02 20
