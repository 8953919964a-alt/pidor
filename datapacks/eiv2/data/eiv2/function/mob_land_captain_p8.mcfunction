execute at @e[tag=e2_drop_captain_p8,limit=1] run summon minecraft:zombie_villager ~ ~1 ~ {CustomName:'{"text":"Lv4 ⭐ Капитан утопленников","color":"red","bold":false}',CustomNameVisible:1b,Silent:1b,ActiveEffects:[{id:"minecraft:fire_resistance",duration:2147483647,amplifier:0b,ambient:1b,show_particles:0b}],PersistenceRequired:1b,Tags:["e2_tmp","e2_mob","e2_elite","e2pt_captain_p8"]}
execute store result score @e[tag=e2_tmp,limit=1] e2_hx run data get entity @e[tag=e2_drop_captain_p8,limit=1] Pos[0] 10
execute store result score @e[tag=e2_tmp,limit=1] e2_hy run data get entity @e[tag=e2_drop_captain_p8,limit=1] Pos[1] 10
execute store result score @e[tag=e2_tmp,limit=1] e2_hz run data get entity @e[tag=e2_drop_captain_p8,limit=1] Pos[2] 10
attribute @e[tag=e2_tmp,limit=1] minecraft:max_health base set 105
attribute @e[tag=e2_tmp,limit=1] minecraft:attack_damage base set 5
attribute @e[tag=e2_tmp,limit=1] minecraft:armor base set 4
attribute @e[tag=e2_tmp,limit=1] minecraft:knockback_resistance base set 1
attribute @e[tag=e2_tmp,limit=1] minecraft:follow_range base set 32
attribute @e[tag=e2_tmp,limit=1] minecraft:movement_speed base set 0.25
attribute @e[tag=e2_tmp,limit=1] minecraft:scale base set 1.2
execute store result entity @e[tag=e2_tmp,limit=1] Health double 1 run scoreboard players set #v e2_tmp 105
execute store result score @e[tag=e2_tmp,limit=1] e2_typeid run scoreboard players set #v e2_tmp 10
execute store result score @e[tag=e2_tmp,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 4
execute store result score @e[tag=e2_tmp,limit=1] e2_lasthp run scoreboard players set #v e2_tmp 1050
execute as @e[tag=e2_tmp,limit=1] run function eiv2:combat_nameplate_prep
tag @e[tag=e2_tmp,limit=1] remove e2_tmp
kill @e[tag=e2_drop_captain_p8]
