execute at @e[tag=e2_drop_leviathan_p11,limit=1] run summon minecraft:zombified_piglin ~ ~1 ~ {CustomName:'{"text":"Lv4 ⭐ Левиафан-молодняк","color":"red","bold":false}',CustomNameVisible:1b,Silent:1b,NoAI:0b,ActiveEffects:[{id:"minecraft:fire_resistance",duration:2147483647,amplifier:0b,ambient:1b,show_particles:0b}],PersistenceRequired:1b,Tags:["e2_tmp","e2_mob","e2_elite","e2pt_leviathan_p11","e2sp_leviathan_p11"]}
execute as @e[tag=e2pt_leviathan_p11,limit=1] store result score @s e2_hx run data get entity @s Pos[0] 10
execute as @e[tag=e2pt_leviathan_p11,limit=1] store result score @s e2_hy run data get entity @s Pos[1] 10
execute as @e[tag=e2pt_leviathan_p11,limit=1] store result score @s e2_hz run data get entity @s Pos[2] 10
execute as @e[tag=e2pt_leviathan_p11,limit=1] run attribute @s minecraft:max_health base set 135
execute as @e[tag=e2pt_leviathan_p11,limit=1] run attribute @s minecraft:attack_damage base set 6
execute as @e[tag=e2pt_leviathan_p11,limit=1] run attribute @s minecraft:armor base set 5
execute as @e[tag=e2pt_leviathan_p11,limit=1] run attribute @s minecraft:knockback_resistance base set 1
execute as @e[tag=e2pt_leviathan_p11,limit=1] run attribute @s minecraft:follow_range base set 32
execute as @e[tag=e2pt_leviathan_p11,limit=1] run attribute @s minecraft:movement_speed base set 0.24
execute as @e[tag=e2pt_leviathan_p11,limit=1] run attribute @s minecraft:scale base set 1.3
execute as @e[tag=e2pt_leviathan_p11,limit=1] store result entity @s Health float 1 run scoreboard players set #v e2_tmp 135
execute store result score @e[tag=e2pt_leviathan_p11,limit=1] e2_typeid run scoreboard players set #v e2_tmp 11
execute store result score @e[tag=e2pt_leviathan_p11,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 4
execute as @e[tag=e2pt_leviathan_p11,limit=1] store result score @s e2_lasthp run scoreboard players set #v e2_tmp 1350
execute as @e[tag=e2pt_leviathan_p11,limit=1] run function eiv2:combat_nameplate_prep
# init по уникальному тегу завершена
kill @e[tag=e2_drop_leviathan_p11]
