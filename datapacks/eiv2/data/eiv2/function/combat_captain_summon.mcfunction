scoreboard players set @s e2_tmp 1
tellraw @a[distance=..20] [{"text":"Капитан зовёт утопленников!","color":"red"}]
summon minecraft:drowned ~ ~ ~ {Tags:["e2csum","e2_mob"],PersistenceRequired:1b,Silent:1b,NoAI:0b,active_effects:[{id:"minecraft:fire_resistance",duration:2147483647,amplifier:0b,ambient:1b,show_particles:0b}]}
execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:max_health base set 22
execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:attack_damage base set 3
execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:armor base set 1
execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:knockback_resistance base set 1
execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:follow_range base set 32
execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:movement_speed base set 0.26
execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:scale base set 1.0
execute as @e[tag=e2csum,limit=1] store result entity @s Health float 1 run scoreboard players set #v e2_tmp 22
execute store result score @e[tag=e2csum,limit=1] e2_typeid run scoreboard players set #v e2_tmp 6
execute store result score @e[tag=e2csum,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 4
execute as @e[tag=e2csum,limit=1] store result score @s e2_hx run data get entity @s Pos[0] 10
execute as @e[tag=e2csum,limit=1] store result score @s e2_hy run data get entity @s Pos[1] 10
execute as @e[tag=e2csum,limit=1] store result score @s e2_hz run data get entity @s Pos[2] 10
execute as @e[tag=e2csum,limit=1] run function eiv2:combat_nameplate_prep
execute as @e[tag=e2csum,limit=1] store result score @s e2_lasthp run scoreboard players set #v e2_tmp 220
tag @e[tag=e2csum,limit=1] remove e2csum
summon minecraft:drowned ~ ~ ~ {Tags:["e2csum","e2_mob"],PersistenceRequired:1b,Silent:1b,NoAI:0b,active_effects:[{id:"minecraft:fire_resistance",duration:2147483647,amplifier:0b,ambient:1b,show_particles:0b}]}
execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:max_health base set 22
execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:attack_damage base set 3
execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:armor base set 1
execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:knockback_resistance base set 1
execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:follow_range base set 32
execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:movement_speed base set 0.26
execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:scale base set 1.0
execute as @e[tag=e2csum,limit=1] store result entity @s Health float 1 run scoreboard players set #v e2_tmp 22
execute store result score @e[tag=e2csum,limit=1] e2_typeid run scoreboard players set #v e2_tmp 6
execute store result score @e[tag=e2csum,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 4
execute as @e[tag=e2csum,limit=1] store result score @s e2_hx run data get entity @s Pos[0] 10
execute as @e[tag=e2csum,limit=1] store result score @s e2_hy run data get entity @s Pos[1] 10
execute as @e[tag=e2csum,limit=1] store result score @s e2_hz run data get entity @s Pos[2] 10
execute as @e[tag=e2csum,limit=1] run function eiv2:combat_nameplate_prep
execute as @e[tag=e2csum,limit=1] store result score @s e2_lasthp run scoreboard players set #v e2_tmp 220
tag @e[tag=e2csum,limit=1] remove e2csum
