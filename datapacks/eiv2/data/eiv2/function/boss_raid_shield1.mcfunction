scoreboard players set #shstage e2_state 1
scoreboard players set #shield_up e2_state 1
effect give @s minecraft:resistance 999999 5 true
tellraw @a[distance=..40] [{"text":"🛡 Архаэль прячется за щитом! Убей его капитанов!","color":"light_purple","bold":true}]
summon minecraft:zombie_villager ~ ~ ~ {Tags:["e2csum","e2_mob","e2_raid_add","e2_elite"],PersistenceRequired:1b,Silent:1b,NoAI:0b,active_effects:[{id:"minecraft:fire_resistance",duration:2147483647,amplifier:0b,ambient:1b,show_particles:0b}]}
execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:max_health base set 240
execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:attack_damage base set 8
execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:armor base set 5
execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:knockback_resistance base set 1
execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:follow_range base set 32
execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:movement_speed base set 0.25
execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:scale base set 1.2
execute as @e[tag=e2csum,limit=1] store result entity @s Health float 1 run scoreboard players set #v e2_tmp 240
execute store result score @e[tag=e2csum,limit=1] e2_typeid run scoreboard players set #v e2_tmp 10
execute store result score @e[tag=e2csum,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 6
execute as @e[tag=e2csum,limit=1] store result score @s e2_hx run data get entity @s Pos[0] 10
execute as @e[tag=e2csum,limit=1] store result score @s e2_hy run data get entity @s Pos[1] 10
execute as @e[tag=e2csum,limit=1] store result score @s e2_hz run data get entity @s Pos[2] 10
execute as @e[tag=e2csum,limit=1] run function eiv2:combat_nameplate_prep
execute as @e[tag=e2csum,limit=1] store result score @s e2_lasthp run scoreboard players set #v e2_tmp 2400
tag @e[tag=e2csum,limit=1] remove e2csum
summon minecraft:zombie_villager ~ ~ ~ {Tags:["e2csum","e2_mob","e2_raid_add","e2_elite"],PersistenceRequired:1b,Silent:1b,NoAI:0b,active_effects:[{id:"minecraft:fire_resistance",duration:2147483647,amplifier:0b,ambient:1b,show_particles:0b}]}
execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:max_health base set 240
execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:attack_damage base set 8
execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:armor base set 5
execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:knockback_resistance base set 1
execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:follow_range base set 32
execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:movement_speed base set 0.25
execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:scale base set 1.2
execute as @e[tag=e2csum,limit=1] store result entity @s Health float 1 run scoreboard players set #v e2_tmp 240
execute store result score @e[tag=e2csum,limit=1] e2_typeid run scoreboard players set #v e2_tmp 10
execute store result score @e[tag=e2csum,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 6
execute as @e[tag=e2csum,limit=1] store result score @s e2_hx run data get entity @s Pos[0] 10
execute as @e[tag=e2csum,limit=1] store result score @s e2_hy run data get entity @s Pos[1] 10
execute as @e[tag=e2csum,limit=1] store result score @s e2_hz run data get entity @s Pos[2] 10
execute as @e[tag=e2csum,limit=1] run function eiv2:combat_nameplate_prep
execute as @e[tag=e2csum,limit=1] store result score @s e2_lasthp run scoreboard players set #v e2_tmp 2400
tag @e[tag=e2csum,limit=1] remove e2csum
summon minecraft:zombie_villager ~ ~ ~ {Tags:["e2csum","e2_mob","e2_raid_add","e2_elite"],PersistenceRequired:1b,Silent:1b,NoAI:0b,active_effects:[{id:"minecraft:fire_resistance",duration:2147483647,amplifier:0b,ambient:1b,show_particles:0b}]}
execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:max_health base set 240
execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:attack_damage base set 8
execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:armor base set 5
execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:knockback_resistance base set 1
execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:follow_range base set 32
execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:movement_speed base set 0.25
execute as @e[tag=e2csum,limit=1] run attribute @s minecraft:scale base set 1.2
execute as @e[tag=e2csum,limit=1] store result entity @s Health float 1 run scoreboard players set #v e2_tmp 240
execute store result score @e[tag=e2csum,limit=1] e2_typeid run scoreboard players set #v e2_tmp 10
execute store result score @e[tag=e2csum,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 6
execute as @e[tag=e2csum,limit=1] store result score @s e2_hx run data get entity @s Pos[0] 10
execute as @e[tag=e2csum,limit=1] store result score @s e2_hy run data get entity @s Pos[1] 10
execute as @e[tag=e2csum,limit=1] store result score @s e2_hz run data get entity @s Pos[2] 10
execute as @e[tag=e2csum,limit=1] run function eiv2:combat_nameplate_prep
execute as @e[tag=e2csum,limit=1] store result score @s e2_lasthp run scoreboard players set #v e2_tmp 2400
tag @e[tag=e2csum,limit=1] remove e2csum
