execute if entity @e[tag=e2_boss_baron] run return 0
execute at @e[tag=e2_drop_baron,limit=1] run summon minecraft:wither ~ ~1 ~ {CustomName:'{"text":"Lv4 👑 Хозяйка Глубин","color":"red","bold":true}',CustomNameVisible:1b,Silent:1b,ActiveEffects:[{id:"minecraft:fire_resistance",duration:2147483647,amplifier:0b,ambient:1b,show_particles:0b}],PersistenceRequired:1b,Tags:["e2_tmp","e2_mob","e2_boss","e2_boss_baron"]}
execute store result score @e[tag=e2_tmp,limit=1] e2_hx run data get entity @e[tag=e2_drop_baron,limit=1] Pos[0] 10
execute store result score @e[tag=e2_tmp,limit=1] e2_hy run data get entity @e[tag=e2_drop_baron,limit=1] Pos[1] 10
execute store result score @e[tag=e2_tmp,limit=1] e2_hz run data get entity @e[tag=e2_drop_baron,limit=1] Pos[2] 10
attribute @e[tag=e2_tmp,limit=1] minecraft:max_health base set 240
attribute @e[tag=e2_tmp,limit=1] minecraft:attack_damage base set 5
attribute @e[tag=e2_tmp,limit=1] minecraft:armor base set 6
attribute @e[tag=e2_tmp,limit=1] minecraft:knockback_resistance base set 1
attribute @e[tag=e2_tmp,limit=1] minecraft:follow_range base set 32
attribute @e[tag=e2_tmp,limit=1] minecraft:movement_speed base set 0.32
attribute @e[tag=e2_tmp,limit=1] minecraft:scale base set 1.0
execute store result entity @e[tag=e2_tmp,limit=1] Health double 1 run scoreboard players set #v e2_tmp 240
execute store result score @e[tag=e2_tmp,limit=1] e2_typeid run scoreboard players set #v e2_tmp 24
execute store result score @e[tag=e2_tmp,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 4
execute store result score @e[tag=e2_tmp,limit=1] e2_lasthp run scoreboard players set #v e2_tmp 2400
execute as @e[tag=e2_tmp,limit=1] run function eiv2:combat_nameplate_prep
tag @e[tag=e2_tmp,limit=1] remove e2_tmp
scoreboard players set #alive_baron e2_state 1
scoreboard players set #t_baron e2_state 600
bossbar set e2_bossbar visible true
bossbar set e2_bossbar name {"text":"Хозяйка Глубин","color":"red","bold":true}
execute at @e[tag=e2_drop_baron,limit=1] run bossbar set e2_bossbar players @a[distance=..60]
execute store result bossbar e2_bossbar value run scoreboard players set #v e2_state 100
execute at @e[tag=e2_drop_baron,limit=1] run tellraw @a[distance=..80] {"text":"⚔ Появился босс: Хозяйка Глубин (Lv4)","color":"red","bold":true}
playsound minecraft:entity.wither.ambient master @a[distance=..60] 1040 71 283
kill @e[tag=e2_drop_baron]
