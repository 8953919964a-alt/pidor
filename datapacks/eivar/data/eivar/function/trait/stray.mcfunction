scoreboard players set @s abcd 9
execute if entity @s[tag=elite] run scoreboard players set @s abcd 6
title @a[distance=..16] actionbar {"text":"Холод","color":"light_purple","italic":false}
effect give @p[gamemode=!spectator,gamemode=!creative] minecraft:slowness 3 1
execute at @p[gamemode=!spectator,gamemode=!creative] run particle minecraft:snowflake ~ ~1 ~ 0.4 0.6 0.4 0.02 30
