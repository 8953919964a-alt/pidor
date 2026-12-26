scoreboard players set @s abcd 9
execute if entity @s[tag=elite] run scoreboard players set @s abcd 6
title @a[distance=..16] actionbar {"text":"Тьма бездны","color":"light_purple","italic":false}
effect give @p[gamemode=!spectator,gamemode=!creative] minecraft:darkness 3 0
effect give @p[gamemode=!spectator,gamemode=!creative] minecraft:slowness 2 1
