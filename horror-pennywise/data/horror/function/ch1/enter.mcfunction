scoreboard players set #chapter horror_var 1
scoreboard players set @s horror_prog 1
experience add @s 1 levels
execute at @s facing entity @s feet positioned ^ ^ ^3 run tp @e[tag=horror_penny,limit=1] ~ ~ ~
tp @s facing entity @e[tag=horror_penny,limit=1]
playsound minecraft:entity.enderman.scream player @s ~ ~ ~ 2 0.7
playsound minecraft:entity.wither.spawn player @s ~ ~ ~ 0.4 1.2
effect give @s minecraft:blindness 1 0 true
effect give @s minecraft:darkness 2 0 true
damage @s 2 minecraft:magic
title @s title {"text":"🎈 НАШЁЛ ТЕБЯ","color":"dark_red","bold":true}
title @s subtitle {"text":"Он был прямо за дверью...","color":"gray"}
tellraw @s {"text":"[Пеннивайз] Ты тоже будешь плавать...","color":"dark_purple","italic":true}
schedule function horror:scare/vanish_house 20t
