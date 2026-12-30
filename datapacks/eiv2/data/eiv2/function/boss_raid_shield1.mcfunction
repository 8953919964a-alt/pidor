scoreboard players set #shstage e2_state 1
scoreboard players set #shield_up e2_state 1
effect give @s minecraft:resistance 999999 5 true
tellraw @a[distance=..40] [{"text":"🛡 Архаэль прячется за щитом! Убей его капитанов!","color":"light_purple","bold":true}]
summon minecraft:zombie_villager ~ ~ ~ {Tags:["e2_tmp","e2_mob","e2_raid_add","e2_elite"],PersistenceRequired:1b,Silent:1b}
attribute @e[tag=e2_tmp,limit=1] minecraft:max_health base set 240
attribute @e[tag=e2_tmp,limit=1] minecraft:attack_damage base set 8
attribute @e[tag=e2_tmp,limit=1] minecraft:armor base set 5
attribute @e[tag=e2_tmp,limit=1] minecraft:knockback_resistance base set 1
attribute @e[tag=e2_tmp,limit=1] minecraft:follow_range base set 32
attribute @e[tag=e2_tmp,limit=1] minecraft:movement_speed base set 0.25
attribute @e[tag=e2_tmp,limit=1] minecraft:scale base set 1.2
execute store result entity @e[tag=e2_tmp,limit=1] Health double 1 run scoreboard players set #v e2_tmp 240
execute store result score @e[tag=e2_tmp,limit=1] e2_typeid run scoreboard players set #v e2_tmp 10
execute store result score @e[tag=e2_tmp,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 6
execute store result score @e[tag=e2_tmp,limit=1] e2_lasthp run scoreboard players set #v e2_tmp 2400
execute store result score @e[tag=e2_tmp,limit=1] e2_hx run data get entity @e[tag=e2_tmp,limit=1] Pos[0] 10
execute store result score @e[tag=e2_tmp,limit=1] e2_hy run data get entity @e[tag=e2_tmp,limit=1] Pos[1] 10
execute store result score @e[tag=e2_tmp,limit=1] e2_hz run data get entity @e[tag=e2_tmp,limit=1] Pos[2] 10
execute as @e[tag=e2_tmp,limit=1] run function eiv2:combat_nameplate_prep
tag @e[tag=e2_tmp,limit=1] remove e2_tmp
summon minecraft:zombie_villager ~ ~ ~ {Tags:["e2_tmp","e2_mob","e2_raid_add","e2_elite"],PersistenceRequired:1b,Silent:1b}
attribute @e[tag=e2_tmp,limit=1] minecraft:max_health base set 240
attribute @e[tag=e2_tmp,limit=1] minecraft:attack_damage base set 8
attribute @e[tag=e2_tmp,limit=1] minecraft:armor base set 5
attribute @e[tag=e2_tmp,limit=1] minecraft:knockback_resistance base set 1
attribute @e[tag=e2_tmp,limit=1] minecraft:follow_range base set 32
attribute @e[tag=e2_tmp,limit=1] minecraft:movement_speed base set 0.25
attribute @e[tag=e2_tmp,limit=1] minecraft:scale base set 1.2
execute store result entity @e[tag=e2_tmp,limit=1] Health double 1 run scoreboard players set #v e2_tmp 240
execute store result score @e[tag=e2_tmp,limit=1] e2_typeid run scoreboard players set #v e2_tmp 10
execute store result score @e[tag=e2_tmp,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 6
execute store result score @e[tag=e2_tmp,limit=1] e2_lasthp run scoreboard players set #v e2_tmp 2400
execute store result score @e[tag=e2_tmp,limit=1] e2_hx run data get entity @e[tag=e2_tmp,limit=1] Pos[0] 10
execute store result score @e[tag=e2_tmp,limit=1] e2_hy run data get entity @e[tag=e2_tmp,limit=1] Pos[1] 10
execute store result score @e[tag=e2_tmp,limit=1] e2_hz run data get entity @e[tag=e2_tmp,limit=1] Pos[2] 10
execute as @e[tag=e2_tmp,limit=1] run function eiv2:combat_nameplate_prep
tag @e[tag=e2_tmp,limit=1] remove e2_tmp
summon minecraft:zombie_villager ~ ~ ~ {Tags:["e2_tmp","e2_mob","e2_raid_add","e2_elite"],PersistenceRequired:1b,Silent:1b}
attribute @e[tag=e2_tmp,limit=1] minecraft:max_health base set 240
attribute @e[tag=e2_tmp,limit=1] minecraft:attack_damage base set 8
attribute @e[tag=e2_tmp,limit=1] minecraft:armor base set 5
attribute @e[tag=e2_tmp,limit=1] minecraft:knockback_resistance base set 1
attribute @e[tag=e2_tmp,limit=1] minecraft:follow_range base set 32
attribute @e[tag=e2_tmp,limit=1] minecraft:movement_speed base set 0.25
attribute @e[tag=e2_tmp,limit=1] minecraft:scale base set 1.2
execute store result entity @e[tag=e2_tmp,limit=1] Health double 1 run scoreboard players set #v e2_tmp 240
execute store result score @e[tag=e2_tmp,limit=1] e2_typeid run scoreboard players set #v e2_tmp 10
execute store result score @e[tag=e2_tmp,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 6
execute store result score @e[tag=e2_tmp,limit=1] e2_lasthp run scoreboard players set #v e2_tmp 2400
execute store result score @e[tag=e2_tmp,limit=1] e2_hx run data get entity @e[tag=e2_tmp,limit=1] Pos[0] 10
execute store result score @e[tag=e2_tmp,limit=1] e2_hy run data get entity @e[tag=e2_tmp,limit=1] Pos[1] 10
execute store result score @e[tag=e2_tmp,limit=1] e2_hz run data get entity @e[tag=e2_tmp,limit=1] Pos[2] 10
execute as @e[tag=e2_tmp,limit=1] run function eiv2:combat_nameplate_prep
tag @e[tag=e2_tmp,limit=1] remove e2_tmp
