title times @s 0 30 5
title @s title {"text":"3","color":"dark_red","bold":true}
title @s subtitle {"text":"он уже рядом...","color":"gray"}
playsound minecraft:block.note_block.bell player @s ~ ~ ~ 1.5 0.7
execute as @s rotated ~180 0 positioned ^ ^ ^2 run playsound minecraft:entity.zombie.step player @s ~ ~ ~ 2 0.5
tellraw @s {"text":"[3] Что-то идёт прямо к тебе...","color":"red"}
