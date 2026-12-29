execute positioned 959 56 -201 if entity @a[distance=..80] if score #alive_mage e2_state matches 1 unless entity @e[tag=e2_boss_mage] run function eiv2:boss_missing_mage
execute if score #gt e2_state matches 0 if score #alive_mage e2_state matches 0 run scoreboard players remove #t_mage e2_state 1
execute as @e[tag=e2_boss_mage,limit=1] unless entity @a[distance=..40] run function eiv2:boss_missing_mage
execute positioned 959 56 -201 if entity @a[distance=..30] if score #gt e2_state matches 0 if score #alive_mage e2_state matches 0 if score #t_mage e2_state matches ..0 run function eiv2:boss_spawn_mage
execute as @e[tag=e2_boss_mage,limit=1] at @s run function eiv2:boss_ai_mage
execute positioned 910 52 -28 if entity @a[distance=..80] if score #alive_hybrid e2_state matches 1 unless entity @e[tag=e2_boss_hybrid] run function eiv2:boss_missing_hybrid
execute if score #gt e2_state matches 0 if score #alive_hybrid e2_state matches 0 run scoreboard players remove #t_hybrid e2_state 1
execute as @e[tag=e2_boss_hybrid,limit=1] unless entity @a[distance=..40] run function eiv2:boss_missing_hybrid
execute positioned 910 52 -28 if entity @a[distance=..30] if score #gt e2_state matches 0 if score #alive_hybrid e2_state matches 0 if score #t_hybrid e2_state matches ..0 run function eiv2:boss_spawn_hybrid
execute as @e[tag=e2_boss_hybrid,limit=1] at @s run function eiv2:boss_ai_hybrid
execute positioned 920 61 -190 if entity @a[distance=..80] if score #alive_phys e2_state matches 1 unless entity @e[tag=e2_boss_phys] run function eiv2:boss_missing_phys
execute if score #gt e2_state matches 0 if score #alive_phys e2_state matches 0 run scoreboard players remove #t_phys e2_state 1
execute as @e[tag=e2_boss_phys,limit=1] unless entity @a[distance=..40] run function eiv2:boss_missing_phys
execute positioned 920 61 -190 if entity @a[distance=..30] if score #gt e2_state matches 0 if score #alive_phys e2_state matches 0 if score #t_phys e2_state matches ..0 run function eiv2:boss_spawn_phys
execute as @e[tag=e2_boss_phys,limit=1] at @s run function eiv2:boss_ai_phys
execute positioned 1091 71 322 if entity @a[distance=..80] if score #alive_baron e2_state matches 1 unless entity @e[tag=e2_boss_baron] run function eiv2:boss_missing_baron
execute if score #gt e2_state matches 0 if score #alive_baron e2_state matches 0 run scoreboard players remove #t_baron e2_state 1
execute as @e[tag=e2_boss_baron,limit=1] unless entity @a[distance=..40] run function eiv2:boss_missing_baron
execute positioned 1091 71 322 if entity @a[distance=..30] if score #gt e2_state matches 0 if score #alive_baron e2_state matches 0 if score #t_baron e2_state matches ..0 run function eiv2:boss_spawn_baron
execute as @e[tag=e2_boss_baron,limit=1] at @s run function eiv2:boss_ai_baron
execute positioned 1010 75 265 if entity @a[distance=..80] if score #alive_raid e2_state matches 1 unless entity @e[tag=e2_boss_raid] run function eiv2:boss_missing_raid
execute if score #gt e2_state matches 0 if score #alive_raid e2_state matches 0 run scoreboard players remove #t_raid e2_state 1
execute as @e[tag=e2_boss_raid,limit=1] unless entity @a[distance=..40] run function eiv2:boss_missing_raid
execute positioned 1010 75 265 if entity @a[distance=..30] if score #gt e2_state matches 0 if score #alive_raid e2_state matches 0 if score #t_raid e2_state matches ..0 run function eiv2:boss_spawn_raid
execute as @e[tag=e2_boss_raid,limit=1] at @s run function eiv2:boss_ai_raid
