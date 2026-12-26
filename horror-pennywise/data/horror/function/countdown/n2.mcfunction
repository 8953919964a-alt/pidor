title times @s 0 30 5
title @s title {"text":"2","color":"dark_red","bold":true}
title @s subtitle {"text":"НЕ ОБОРАЧИВАЙСЯ","color":"gold","bold":true}
playsound minecraft:block.note_block.bell player @s ~ ~ ~ 1.5 0.6
execute as @s rotated ~180 0 positioned ^ ^ ^2 run playsound minecraft:entity.zombie.step player @s ~ ~ ~ 2 0.5
tellraw @s {"text":"[2] Оно почти дошло...","color":"red"}
