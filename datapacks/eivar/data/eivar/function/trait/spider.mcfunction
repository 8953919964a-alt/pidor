scoreboard players set @s abcd 9
execute if entity @s[tag=elite] run scoreboard players set @s abcd 6
title @a[distance=..16] actionbar {"text":"Паутина","color":"light_purple","italic":false}
effect give @p[gamemode=!spectator,gamemode=!creative] minecraft:slowness 2 2
particle minecraft:item_cobweb ~ ~1 ~ 0.5 0.5 0.5 0.1 20
