scoreboard players set @s abcd 9
execute if entity @s[tag=elite] run scoreboard players set @s abcd 6
title @a[distance=..16] actionbar {"text":"Скачок за спину","color":"light_purple","italic":false}
execute at @p[gamemode=!spectator,gamemode=!creative] rotated ~ 0 if block ^ ^ ^-1.5 #minecraft:replaceable if block ^ ^1 ^-1.5 #minecraft:replaceable run tp @s ^ ^ ^-1.5
playsound minecraft:entity.enderman.teleport hostile @a ~ ~ ~
