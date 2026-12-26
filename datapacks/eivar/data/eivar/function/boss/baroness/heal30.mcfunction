tag @s add healed30
execute store result score #h tmp run attribute @s minecraft:max_health get 10
scoreboard players operation #h tmp *= #65 mx
scoreboard players operation #h tmp /= #100 mx
execute store result entity @s Health float 0.1 run scoreboard players get #h tmp
title @a[distance=..30] actionbar {"text":"Кровавая Баронесса пьёт кровь и восстанавливается до 65%!","color":"red","italic":false,"bold":true}
tellraw @a[distance=..30] ["",{"text":"Кровавая Баронесса утоляет жажду и поднимается до 65% здоровья!","color":"dark_red","italic":false,"bold":true}]
playsound minecraft:entity.evoker.cast_spell hostile @a ~ ~ ~ 1 0.7
particle minecraft:heart ~ ~2 ~ 1 1 1 0 40 force
