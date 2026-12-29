tag @s remove p2
tag @s remove healed30
tag @s remove rage
attribute @s minecraft:movement_speed modifier remove eivar:baroness_p2
attribute @s minecraft:max_health base set 2700
attribute @s minecraft:attack_damage base set 43.2
attribute @s minecraft:armor base set 0
attribute @s minecraft:armor_toughness base set 0
kill @e[tag=add_baroness]
tp @s -156 0 -156
execute store result entity @s Health float 1 run attribute @s minecraft:max_health get 1
scoreboard players set #baroness prevh 2700
