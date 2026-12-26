scoreboard players set @s abcd 9
execute if entity @s[tag=elite] run scoreboard players set @s abcd 6
title @a[distance=..16] actionbar {"text":"Абордажный крюк","color":"light_purple","italic":false}
execute facing entity @p[gamemode=!spectator,gamemode=!creative] feet rotated ~ 0 if block ^ ^0.5 ^1.5 #minecraft:replaceable if block ^ ^1.5 ^1.5 #minecraft:replaceable as @p[gamemode=!spectator,gamemode=!creative] run tp @s ^ ^ ^1.5
playsound minecraft:entity.fishing_bobber.retrieve hostile @a ~ ~ ~
