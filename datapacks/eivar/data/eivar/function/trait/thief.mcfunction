scoreboard players set @s abcd 9
execute if entity @s[tag=elite] run scoreboard players set @s abcd 6
title @a[distance=..16] actionbar {"text":"Уход в тень","color":"light_purple","italic":false}
effect give @s minecraft:invisibility 2 0
effect give @s minecraft:speed 2 1
particle minecraft:large_smoke ~ ~1 ~ 0.4 0.6 0.4 0.02 30
