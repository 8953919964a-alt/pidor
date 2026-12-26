scoreboard players set @s horror_joined 1
scoreboard players set @s horror_lastdeath 0
scoreboard players set @s horror_prog 0
scoreboard players set @s horror_sec 0
scoreboard players set @s horror_enter 0
spreadplayers 0 0 0 1 false @s
execute unless score #built horror_var matches 1 run function horror:build/start
title @s title {"text":"🎈 Красные шарики","color":"dark_red","bold":true}
title @s subtitle {"text":"Найди особняк на востоке. Иди по красным столбикам.","color":"gray"}
tellraw @s {"text":"=== ПЕННИВАЙЗ: КРАСНЫЕ ШАРИКИ ===","color":"dark_red","bold":true}
tellraw @s {"text":"Дождь. Тьма. Особняк на востоке, за ним — канализация и цирк. Пройди все главы, собирай красные шарики и не попадайся ему.","color":"gray"}
tellraw @s {"text":"Прячься за бочками, когда он рядом: затаись вплотную к бочкам — он потеряет твой след.","color":"gray","italic":true}
tellraw @s {"text":"Спринт — Shift не поможет от него надолго. Беги и прячься.","color":"gray","italic":true}
give @s minecraft:torch 8
playsound minecraft:ambient.cave player @s ~ ~ ~ 0.7 0.6
