scoreboard players set #chapter horror_var 5
scoreboard players set @a horror_prog 4
tp @s facing entity @e[tag=horror_penny,limit=1]
playsound minecraft:entity.enderman.scream player @s ~ ~ ~ 2 0.6
playsound minecraft:entity.wither.spawn player @s ~ ~ ~ 0.6 1.1
effect give @s minecraft:blindness 1 0 true
title @s title {"text":"🎈 ПОПАЛСЯ!","color":"dark_red","bold":true}
schedule function horror:win/finish 20t
