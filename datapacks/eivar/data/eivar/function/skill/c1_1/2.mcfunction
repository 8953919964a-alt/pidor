execute rotated ~ 0 positioned ^ ^ ^1 if block ~ ~ ~ #minecraft:replaceable if block ~ ~1 ~ #minecraft:replaceable run tp @s ~ ~ ~
execute rotated ~ 0 positioned ^ ^ ^2 if block ~ ~ ~ #minecraft:replaceable if block ~ ~1 ~ #minecraft:replaceable run tp @s ~ ~ ~
execute rotated ~ 0 positioned ^ ^ ^3 if block ~ ~ ~ #minecraft:replaceable if block ~ ~1 ~ #minecraft:replaceable run tp @s ~ ~ ~
execute rotated ~ 0 positioned ^ ^ ^4 if block ~ ~ ~ #minecraft:replaceable if block ~ ~1 ~ #minecraft:replaceable run tp @s ~ ~ ~
execute rotated ~ 0 positioned ^ ^ ^5 if block ~ ~ ~ #minecraft:replaceable if block ~ ~1 ~ #minecraft:replaceable run tp @s ~ ~ ~
execute at @s run particle minecraft:cloud ~ ~0.5 ~ 0.6 0.2 0.6 0.05 30
playsound minecraft:entity.player.attack.sweep player @s
execute at @s run execute as @e[tag=mob,distance=..3] run tag @s add aoe
execute at @s run execute as @e[tag=mob,distance=..3] run damage @s 12 minecraft:player_attack by @p
