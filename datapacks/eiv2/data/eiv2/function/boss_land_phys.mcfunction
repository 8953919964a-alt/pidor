execute if entity @e[tag=e2_boss_phys] run return 0
execute at @e[tag=e2_drop_phys,limit=1] run summon minecraft:ravager ~ ~1 ~ {CustomName:'{"text":"Lv4 👑 Громила Залива","color":"red","bold":true}',CustomNameVisible:1b,Silent:1b,NoAI:0b,ActiveEffects:[{id:"minecraft:fire_resistance",duration:2147483647,amplifier:0b,ambient:1b,show_particles:0b}],PersistenceRequired:1b,Tags:["e2_tmp","e2_mob","e2_boss","e2_boss_phys"]}
execute as @e[tag=e2_boss_phys,limit=1] store result score @s e2_hx run data get entity @s Pos[0] 10
execute as @e[tag=e2_boss_phys,limit=1] store result score @s e2_hy run data get entity @s Pos[1] 10
execute as @e[tag=e2_boss_phys,limit=1] store result score @s e2_hz run data get entity @s Pos[2] 10
execute as @e[tag=e2_boss_phys,limit=1] run attribute @s minecraft:max_health base set 180
execute as @e[tag=e2_boss_phys,limit=1] run attribute @s minecraft:attack_damage base set 7
execute as @e[tag=e2_boss_phys,limit=1] run attribute @s minecraft:armor base set 4
execute as @e[tag=e2_boss_phys,limit=1] run attribute @s minecraft:knockback_resistance base set 1
execute as @e[tag=e2_boss_phys,limit=1] run attribute @s minecraft:follow_range base set 32
execute as @e[tag=e2_boss_phys,limit=1] run attribute @s minecraft:movement_speed base set 0.28
execute as @e[tag=e2_boss_phys,limit=1] run attribute @s minecraft:scale base set 1.35
execute as @e[tag=e2_boss_phys,limit=1] store result entity @s Health double 1 run scoreboard players set #v e2_tmp 180
execute store result score @e[tag=e2_boss_phys,limit=1] e2_typeid run scoreboard players set #v e2_tmp 23
execute store result score @e[tag=e2_boss_phys,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 4
execute as @e[tag=e2_boss_phys,limit=1] store result score @s e2_lasthp run scoreboard players set #v e2_tmp 1800
execute as @e[tag=e2_boss_phys,limit=1] run function eiv2:combat_nameplate_prep
# init по уникальному тегу завершена
scoreboard players set #alive_phys e2_state 1
scoreboard players set #bage_phys e2_state 0
scoreboard players set #t_phys e2_state 300
bossbar set e2_bossbar visible true
bossbar set e2_bossbar name {"text":"Громила Залива","color":"red","bold":true}
execute at @e[tag=e2_drop_phys,limit=1] run bossbar set e2_bossbar players @a[distance=..60]
execute store result bossbar e2_bossbar value run scoreboard players set #v e2_state 100
execute at @e[tag=e2_drop_phys,limit=1] run tellraw @a[distance=..80] {"text":"⚔ Появился босс: Громила Залива (Lv4)","color":"red","bold":true}
playsound minecraft:entity.ravager.ambient master @a[distance=..60] 1070 85 94
kill @e[tag=e2_drop_phys]
