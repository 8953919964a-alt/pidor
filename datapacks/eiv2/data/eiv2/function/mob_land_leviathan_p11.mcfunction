execute at @e[tag=e2_drop_leviathan_p11,limit=1] run summon minecraft:zombified_piglin ~ ~1 ~ {CustomName:'{"text":"Lv4 ⭐ Левиафан-молодняк","color":"red","bold":false}',CustomNameVisible:1b,Silent:1b,ActiveEffects:[{id:"minecraft:fire_resistance",duration:2147483647,amplifier:0b,ambient:1b,show_particles:0b}],PersistenceRequired:1b,Tags:["e2_tmp","e2_mob","e2_elite","e2pt_leviathan_p11"]}
execute store result score @e[tag=e2_tmp,limit=1] e2_hx run data get entity @e[tag=e2_drop_leviathan_p11,limit=1] Pos[0] 10
execute store result score @e[tag=e2_tmp,limit=1] e2_hy run data get entity @e[tag=e2_drop_leviathan_p11,limit=1] Pos[1] 10
execute store result score @e[tag=e2_tmp,limit=1] e2_hz run data get entity @e[tag=e2_drop_leviathan_p11,limit=1] Pos[2] 10
attribute @e[tag=e2_tmp,limit=1] minecraft:max_health base set 135
attribute @e[tag=e2_tmp,limit=1] minecraft:attack_damage base set 6
attribute @e[tag=e2_tmp,limit=1] minecraft:armor base set 5
attribute @e[tag=e2_tmp,limit=1] minecraft:knockback_resistance base set 1
attribute @e[tag=e2_tmp,limit=1] minecraft:follow_range base set 32
attribute @e[tag=e2_tmp,limit=1] minecraft:movement_speed base set 0.24
attribute @e[tag=e2_tmp,limit=1] minecraft:scale base set 1.3
execute store result entity @e[tag=e2_tmp,limit=1] Health double 1 run scoreboard players set #v e2_tmp 135
execute store result score @e[tag=e2_tmp,limit=1] e2_typeid run scoreboard players set #v e2_tmp 11
execute store result score @e[tag=e2_tmp,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 4
execute store result score @e[tag=e2_tmp,limit=1] e2_lasthp run scoreboard players set #v e2_tmp 1350
execute as @e[tag=e2_tmp,limit=1] run function eiv2:combat_nameplate_prep
tag @e[tag=e2_tmp,limit=1] remove e2_tmp
kill @e[tag=e2_drop_leviathan_p11]
