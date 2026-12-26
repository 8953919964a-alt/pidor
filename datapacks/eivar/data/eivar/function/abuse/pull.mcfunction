scoreboard players set @s nohit 0
scoreboard players set @s eng 0
tp @p ~ ~ ~
execute store result score #x tmp run attribute @s minecraft:attack_damage get 30
execute store result storage eivar:tmp x.d double 0.1 run scoreboard players get #x tmp
function eivar:abuse/dmg with storage eivar:tmp x
particle minecraft:reverse_portal ~ ~1 ~ 0.4 0.8 0.4 0.05 40 force
playsound minecraft:entity.enderman.teleport hostile @a ~ ~ ~ 1 0.7
title @p actionbar {"text":"Тебя притянули: удар x3","color":"dark_red"}
