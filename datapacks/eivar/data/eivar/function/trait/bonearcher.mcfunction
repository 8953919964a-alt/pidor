scoreboard players set @s abcd 9
execute if entity @s[tag=elite] run scoreboard players set @s abcd 6
title @a[distance=..16] actionbar {"text":"Проклятие слабости","color":"light_purple","italic":false}
effect give @p[gamemode=!spectator,gamemode=!creative] minecraft:weakness 4 0
