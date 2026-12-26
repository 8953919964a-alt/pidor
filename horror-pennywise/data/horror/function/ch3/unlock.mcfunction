clear @s minecraft:tripwire_hook 1
execute at @e[tag=hdoor,limit=1] run fill ~-1 ~-1 ~-1 ~1 ~-1 ~1 minecraft:air
execute at @e[tag=hdoor,limit=1] run spawnpoint @a ~ ~ ~
title @s title {"text":"⬇ ВНИЗ, В КАНАЛИЗАЦИЮ","color":"dark_red","bold":true}
title @s subtitle {"text":"Спускайся по лестнице. Там темно и мокро...","color":"gray"}
tellraw @s {"text":"Решётка открыта. Оттуда пахнет сыростью и чем-то сладким...","color":"gray","italic":true}
playsound minecraft:entity.zombie.ambient player @s ~ ~ ~ 1.5 0.6
give @s minecraft:torch 16
scoreboard players set #chapter horror_var 3
scoreboard players set @s horror_prog 2
scoreboard players set #mtimer horror_var 300
experience add @s 2 levels
