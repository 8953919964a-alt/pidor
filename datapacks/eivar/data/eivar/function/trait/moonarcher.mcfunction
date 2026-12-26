scoreboard players set @s abcd 9
execute if entity @s[tag=elite] run scoreboard players set @s abcd 6
title @a[distance=..16] actionbar {"text":"Лунная метка","color":"light_purple","italic":false}
effect give @p[gamemode=!spectator,gamemode=!creative] minecraft:glowing 5 0
effect give @s minecraft:speed 3 1
