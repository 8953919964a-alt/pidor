execute at @e[tag=e2_drop_overseer_p0,limit=1] run summon minecraft:pillager ~ ~1 ~ {CustomName:'{"text":"Lv3 ⭐ Портовый надзиратель","color":"red","bold":false}',CustomNameVisible:1b,Silent:1b,NoAI:0b,ActiveEffects:[{id:"minecraft:fire_resistance",duration:2147483647,amplifier:0b,ambient:1b,show_particles:0b}],PersistenceRequired:1b,Tags:["e2_tmp","e2_mob","e2_elite","e2pt_overseer_p0","e2sp_overseer_p0"]}
execute as @e[tag=e2pt_overseer_p0,limit=1] store result score @s e2_hx run data get entity @s Pos[0] 10
execute as @e[tag=e2pt_overseer_p0,limit=1] store result score @s e2_hy run data get entity @s Pos[1] 10
execute as @e[tag=e2pt_overseer_p0,limit=1] store result score @s e2_hz run data get entity @s Pos[2] 10
execute as @e[tag=e2pt_overseer_p0,limit=1] run attribute @s minecraft:max_health base set 60
execute as @e[tag=e2pt_overseer_p0,limit=1] run attribute @s minecraft:attack_damage base set 4
execute as @e[tag=e2pt_overseer_p0,limit=1] run attribute @s minecraft:armor base set 3
execute as @e[tag=e2pt_overseer_p0,limit=1] run attribute @s minecraft:knockback_resistance base set 1
execute as @e[tag=e2pt_overseer_p0,limit=1] run attribute @s minecraft:follow_range base set 32
execute as @e[tag=e2pt_overseer_p0,limit=1] run attribute @s minecraft:movement_speed base set 0.26
execute as @e[tag=e2pt_overseer_p0,limit=1] run attribute @s minecraft:scale base set 1.05
execute as @e[tag=e2pt_overseer_p0,limit=1] store result entity @s Health float 1 run scoreboard players set #v e2_tmp 60
execute store result score @e[tag=e2pt_overseer_p0,limit=1] e2_typeid run scoreboard players set #v e2_tmp 7
execute store result score @e[tag=e2pt_overseer_p0,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 3
execute as @e[tag=e2pt_overseer_p0,limit=1] store result score @s e2_lasthp run scoreboard players set #v e2_tmp 600
execute as @e[tag=e2pt_overseer_p0,limit=1] run function eiv2:combat_nameplate_prep
# init по уникальному тегу завершена
kill @e[tag=e2_drop_overseer_p0]
