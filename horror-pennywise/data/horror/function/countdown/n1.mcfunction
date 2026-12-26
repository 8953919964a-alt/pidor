title times @s 0 30 5
title @s title {"text":"1","color":"red","bold":true}
title @s subtitle {"text":"ОНО ПРЯМО ЗА ТОБОЙ","color":"dark_red","bold":true}
playsound minecraft:block.note_block.bell player @s ~ ~ ~ 1.5 0.5
execute as @s rotated ~180 0 positioned ^ ^ ^2 run playsound minecraft:entity.zombie.step player @s ~ ~ ~ 2 0.4
tellraw @s {"text":"[1] НЕ ОБОРАЧИВАЙСЯ!!!","color":"dark_red","bold":true}
