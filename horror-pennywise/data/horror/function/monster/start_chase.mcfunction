scoreboard players set #mstate horror_var 2
scoreboard players set #mtimer horror_var 400
execute if score #balloons horror_var matches 0 attribute @e[tag=horror_penny,limit=1] minecraft:movement_speed base set 0.29
execute if score #balloons horror_var matches 1 attribute @e[tag=horror_penny,limit=1] minecraft:movement_speed base set 0.3
execute if score #balloons horror_var matches 2 attribute @e[tag=horror_penny,limit=1] minecraft:movement_speed base set 0.31
execute if score #balloons horror_var matches 3 attribute @e[tag=horror_penny,limit=1] minecraft:movement_speed base set 0.32
execute if score #balloons horror_var matches 4 attribute @e[tag=horror_penny,limit=1] minecraft:movement_speed base set 0.33
playsound minecraft:entity.phantom.screech player @a ~ ~ ~ 1.5 0.9
playsound minecraft:entity.creeper.prime player @a ~ ~ ~ 1.5 1.1
title @a title {"text":"🎈 ОН ИДЁТ ЗА ТОБОЙ!","color":"dark_red","bold":true}
title @a subtitle {"text":"Беги! Прячься за бочки — вплотную к ним.","color":"red"}
bossbar set horror:timer name {"text":"🎈 ОН ИДЁТ ЗА ТОБОЙ! БЕГИ ИЛИ ПРЯЧЬСЯ!","color":"red","bold":true}
schedule function horror:scare/bossbar_back 200t
