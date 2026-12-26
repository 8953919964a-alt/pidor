scoreboard players set @s abcd 9
execute if entity @s[tag=elite] run scoreboard players set @s abcd 6
title @a[distance=..16] actionbar {"text":"Динамит","color":"light_purple","italic":false}
execute at @p[gamemode=!spectator,gamemode=!creative] run particle minecraft:explosion ~ ~0.5 ~ 0.5 0.3 0.5 0 6
playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 0.6
execute store result storage eivar:tmp a float 0.05 run attribute @s minecraft:attack_damage get 10
function eivar:trait/hurt with storage eivar:tmp
