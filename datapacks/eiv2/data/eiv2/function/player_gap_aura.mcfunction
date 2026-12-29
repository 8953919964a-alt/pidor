scoreboard players set #ml e2_tmp 0
execute store result score #ml e2_tmp run scoreboard players get @e[tag=e2_mob,sort=nearest,limit=1,distance=..6] e2_mlvl
scoreboard players operation #gap e2_tmp = #ml e2_tmp
scoreboard players operation #gap e2_tmp -= @s e2_lvl
scoreboard players operation #gap e2_tmp -= #c3 e2_tmp
execute if score #gap e2_tmp matches 4.. run effect give @s minecraft:weakness 2 3 true
execute if score #gap e2_tmp matches 3 run effect give @s minecraft:weakness 2 2 true
execute if score #gap e2_tmp matches 2 run effect give @s minecraft:weakness 2 1 true
execute if score #gap e2_tmp matches 1 run effect give @s minecraft:weakness 2 0 true
