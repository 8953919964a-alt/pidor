execute at @e[tag=horror_penny,limit=1] run particle minecraft:explosion ~ ~1 ~ 1 1 1 0.2 5
execute at @e[tag=hwin,limit=1] run particle minecraft:firework ~ ~2 ~ 2 2 2 0.3 80
scoreboard players set #mstate horror_var 0
scoreboard players set #mtimer horror_var 999999
attribute @e[tag=horror_penny,limit=1] minecraft:movement_speed base set 0
execute at @e[tag=hden1,limit=1] run tp @e[tag=horror_penny,limit=1] ~ ~1 ~
title @a title {"text":"🏆 ТЫ ВЫБРАЛСЯ","color":"gold","bold":true}
title @a subtitle {"text":"Пеннивайз растворился во тьме... пока что","color":"yellow"}
tellraw @a {"text":"🏆 Ты прошёл особняк, канализацию и сбежал от Пеннивайза через цирк. Рассвет близко.","color":"gold","bold":true}
tellraw @a {"text":"Но где-то в темноте всё ещё качается красный шарик... 🎈","color":"gray","italic":true}
playsound minecraft:entity.player.levelup player @a ~ ~ ~ 1 1.2
playsound minecraft:entity.firework_rocket.blast player @a ~ ~ ~ 1 1
give @a minecraft:diamond 5
give @a minecraft:golden_apple 2
time set day
weather clear
