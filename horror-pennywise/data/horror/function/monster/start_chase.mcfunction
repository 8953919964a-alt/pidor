scoreboard players set #mstate horror_var 2
scoreboard players set #mtimer horror_var 400
attribute @e[tag=horror_penny,limit=1] minecraft:movement_speed base set 0.31
playsound minecraft:entity.phantom.screech player @a ~ ~ ~ 1.5 0.9
playsound minecraft:entity.creeper.prime player @a ~ ~ ~ 1.5 1.1
title @a title {"text":"🎈 ОН ИДЁТ ЗА ТОБОЙ!","color":"dark_red","bold":true}
title @a subtitle {"text":"Беги! Прячься за бочки — вплотную к ним.","color":"red"}
bossbar set horror:timer name {"text":"🎈 ОН ИДЁТ ЗА ТОБОЙ! БЕГИ ИЛИ ПРЯЧЬСЯ!","color":"red","bold":true}
schedule function horror:scare/bossbar_back 200t
