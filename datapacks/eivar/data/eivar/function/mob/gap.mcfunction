scoreboard players operation #g tmp = @s mlvl
scoreboard players operation #g tmp -= @p lvl
scoreboard players remove #g tmp 3
execute if score #g tmp matches ..0 run scoreboard players set #g tmp 0
execute if score #g tmp matches 10.. run scoreboard players set #g tmp 10
execute if score #g tmp = @s gapv run return 0
scoreboard players operation @s gapv = #g tmp
attribute @s minecraft:attack_damage modifier remove eivar:gap
execute if score #g tmp matches 1 run attribute @s minecraft:attack_damage modifier add eivar:gap 0.1 add_multiplied_total
execute if score #g tmp matches 2 run attribute @s minecraft:attack_damage modifier add eivar:gap 0.2 add_multiplied_total
execute if score #g tmp matches 3 run attribute @s minecraft:attack_damage modifier add eivar:gap 0.3 add_multiplied_total
execute if score #g tmp matches 4 run attribute @s minecraft:attack_damage modifier add eivar:gap 0.4 add_multiplied_total
execute if score #g tmp matches 5 run attribute @s minecraft:attack_damage modifier add eivar:gap 0.5 add_multiplied_total
execute if score #g tmp matches 6 run attribute @s minecraft:attack_damage modifier add eivar:gap 0.6 add_multiplied_total
execute if score #g tmp matches 7 run attribute @s minecraft:attack_damage modifier add eivar:gap 0.7 add_multiplied_total
execute if score #g tmp matches 8 run attribute @s minecraft:attack_damage modifier add eivar:gap 0.8 add_multiplied_total
execute if score #g tmp matches 9 run attribute @s minecraft:attack_damage modifier add eivar:gap 0.9 add_multiplied_total
execute if score #g tmp matches 10 run attribute @s minecraft:attack_damage modifier add eivar:gap 1.0 add_multiplied_total
