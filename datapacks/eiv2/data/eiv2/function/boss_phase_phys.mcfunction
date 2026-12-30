scoreboard players set #ph_phys e2_state 1
tellraw @a[distance=..30] [{"text":"Громила втаптывает слизней в бой!","color":"red"}]
summon minecraft:slime ~ ~ ~ {Tags:["e2_tmp","e2_mob"],PersistenceRequired:1b,Silent:1b}
attribute @e[tag=e2_tmp,limit=1] minecraft:max_health base set 64
attribute @e[tag=e2_tmp,limit=1] minecraft:attack_damage base set 3
attribute @e[tag=e2_tmp,limit=1] minecraft:armor base set 0
attribute @e[tag=e2_tmp,limit=1] minecraft:knockback_resistance base set 1
attribute @e[tag=e2_tmp,limit=1] minecraft:follow_range base set 32
attribute @e[tag=e2_tmp,limit=1] minecraft:movement_speed base set 0.22
attribute @e[tag=e2_tmp,limit=1] minecraft:scale base set 1.6
execute store result entity @e[tag=e2_tmp,limit=1] Health double 1 run scoreboard players set #v e2_tmp 64
execute store result score @e[tag=e2_tmp,limit=1] e2_typeid run scoreboard players set #v e2_tmp 4
execute store result score @e[tag=e2_tmp,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 3
execute store result score @e[tag=e2_tmp,limit=1] e2_lasthp run scoreboard players set #v e2_tmp 640
execute store result score @e[tag=e2_tmp,limit=1] e2_hx run data get entity @e[tag=e2_tmp,limit=1] Pos[0] 10
execute store result score @e[tag=e2_tmp,limit=1] e2_hy run data get entity @e[tag=e2_tmp,limit=1] Pos[1] 10
execute store result score @e[tag=e2_tmp,limit=1] e2_hz run data get entity @e[tag=e2_tmp,limit=1] Pos[2] 10
execute as @e[tag=e2_tmp,limit=1] run function eiv2:combat_nameplate_prep
tag @e[tag=e2_tmp,limit=1] remove e2_tmp
summon minecraft:slime ~ ~ ~ {Tags:["e2_tmp","e2_mob"],PersistenceRequired:1b,Silent:1b}
attribute @e[tag=e2_tmp,limit=1] minecraft:max_health base set 64
attribute @e[tag=e2_tmp,limit=1] minecraft:attack_damage base set 3
attribute @e[tag=e2_tmp,limit=1] minecraft:armor base set 0
attribute @e[tag=e2_tmp,limit=1] minecraft:knockback_resistance base set 1
attribute @e[tag=e2_tmp,limit=1] minecraft:follow_range base set 32
attribute @e[tag=e2_tmp,limit=1] minecraft:movement_speed base set 0.22
attribute @e[tag=e2_tmp,limit=1] minecraft:scale base set 1.6
execute store result entity @e[tag=e2_tmp,limit=1] Health double 1 run scoreboard players set #v e2_tmp 64
execute store result score @e[tag=e2_tmp,limit=1] e2_typeid run scoreboard players set #v e2_tmp 4
execute store result score @e[tag=e2_tmp,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 3
execute store result score @e[tag=e2_tmp,limit=1] e2_lasthp run scoreboard players set #v e2_tmp 640
execute store result score @e[tag=e2_tmp,limit=1] e2_hx run data get entity @e[tag=e2_tmp,limit=1] Pos[0] 10
execute store result score @e[tag=e2_tmp,limit=1] e2_hy run data get entity @e[tag=e2_tmp,limit=1] Pos[1] 10
execute store result score @e[tag=e2_tmp,limit=1] e2_hz run data get entity @e[tag=e2_tmp,limit=1] Pos[2] 10
execute as @e[tag=e2_tmp,limit=1] run function eiv2:combat_nameplate_prep
tag @e[tag=e2_tmp,limit=1] remove e2_tmp
