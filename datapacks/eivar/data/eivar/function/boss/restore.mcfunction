scoreboard players set @s idle 0
execute store result score #h tmp run data get entity @s Health 10
execute store result score #m tmp run attribute @s minecraft:max_health get 10
execute if score #h tmp >= #m tmp run return 0
execute store result entity @s Health float 0.1 run scoreboard players get #m tmp
scoreboard players operation @s cur = #m tmp
scoreboard players operation @s mhp = #m tmp
tag @s remove rage
tag @s remove mirror
effect clear @s speed
effect clear @s strength
execute if entity @s[tag=b_arkh] run function eivar:boss/restore_arkh
execute if entity @s[tag=b_baroness] run function eivar:boss/baroness/restore
function eivar:hp/name
particle minecraft:heart ~ ~2 ~ 1 1 1 0 30 force
title @a[distance=..30] actionbar {"text":"Босс полностью восстановил здоровье","color":"red","italic":false,"bold":true}
