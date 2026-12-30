execute at @e[tag=e2_drop_captain_p8,limit=1] run summon minecraft:zombie_villager ~ ~1 ~ {CustomName:'{"text":"Lv4 ⭐ Капитан утопленников","color":"red","bold":false}',CustomNameVisible:1b,Silent:1b,NoAI:0b,active_effects:[{id:"minecraft:fire_resistance",duration:-1,show_particles:0b}],PersistenceRequired:1b,Tags:["e2_tmp","e2_mob","e2_elite","e2pt_captain_p8","e2sp_captain_p8","e2_new"],ArmorItems:[{},{},{},{id:"minecraft:iron_helmet",Count:1b}]}
execute as @e[tag=e2_new,limit=1] store result score @s e2_hx run data get entity @s Pos[0] 10
execute as @e[tag=e2_new,limit=1] store result score @s e2_hy run data get entity @s Pos[1] 10
execute as @e[tag=e2_new,limit=1] store result score @s e2_hz run data get entity @s Pos[2] 10
execute as @e[tag=e2_new,limit=1] run attribute @s minecraft:max_health base set 105
execute as @e[tag=e2_new,limit=1] run attribute @s minecraft:attack_damage base set 5
execute as @e[tag=e2_new,limit=1] run attribute @s minecraft:armor base set 4
execute as @e[tag=e2_new,limit=1] run attribute @s minecraft:knockback_resistance base set 1
execute as @e[tag=e2_new,limit=1] run attribute @s minecraft:follow_range base set 32
execute as @e[tag=e2_new,limit=1] run attribute @s minecraft:movement_speed base set 0.25
execute as @e[tag=e2_new,limit=1] run attribute @s minecraft:scale base set 1.2
execute as @e[tag=e2_new,limit=1] store result entity @s Health float 1 run scoreboard players set #v e2_tmp 105
execute store result score @e[tag=e2_new,limit=1] e2_typeid run scoreboard players set #v e2_tmp 10
execute store result score @e[tag=e2_new,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 4
execute as @e[tag=e2_new,limit=1] run function eiv2:combat_nameplate_prep
execute as @e[tag=e2_new,limit=1] store result score @s e2_lasthp run scoreboard players set #v e2_tmp 1050
tag @e[tag=e2_new] remove e2_new
# init по уникальному тегу завершена
kill @e[tag=e2_drop_captain_p8]
