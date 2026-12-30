execute if score #gt e2_state matches 0 if score #alive_mage e2_state matches 1 positioned 991 69 48 if entity @a[distance=..80] unless entity @e[tag=e2_boss_mage] run function eiv2:boss_missing_mage
execute if score #gt e2_state matches 0 if score #alive_mage e2_state matches 0 run scoreboard players remove #t_mage e2_state 1
execute if score #alive_mage e2_state matches 1 if entity @e[tag=e2_boss_mage] run scoreboard players add #bage_mage e2_state 1
execute if score #gt e2_state matches 0 if score #alive_mage e2_state matches 1 if score #bage_mage e2_state matches 100.. as @e[tag=e2_boss_mage,limit=1] unless entity @a[distance=..40] run function eiv2:boss_missing_mage
execute if score #gt e2_state matches 0 if score #alive_mage e2_state matches 0 if score #t_mage e2_state matches ..0 positioned 991 69 48 if entity @a[distance=..30] unless entity @e[tag=e2_drop_mage] run function eiv2:boss_spawn_mage
execute if score #alive_mage e2_state matches 1 as @e[tag=e2_boss_mage,limit=1] at @s run function eiv2:boss_ai_mage
execute if score #gt e2_state matches 0 if score #alive_hybrid e2_state matches 1 positioned 914 53 71 if entity @a[distance=..80] unless entity @e[tag=e2_boss_hybrid] run function eiv2:boss_missing_hybrid
execute if score #gt e2_state matches 0 if score #alive_hybrid e2_state matches 0 run scoreboard players remove #t_hybrid e2_state 1
execute if score #alive_hybrid e2_state matches 1 if entity @e[tag=e2_boss_hybrid] run scoreboard players add #bage_hybrid e2_state 1
execute if score #gt e2_state matches 0 if score #alive_hybrid e2_state matches 1 if score #bage_hybrid e2_state matches 100.. as @e[tag=e2_boss_hybrid,limit=1] unless entity @a[distance=..40] run function eiv2:boss_missing_hybrid
execute if score #gt e2_state matches 0 if score #alive_hybrid e2_state matches 0 if score #t_hybrid e2_state matches ..0 positioned 914 53 71 if entity @a[distance=..30] unless entity @e[tag=e2_drop_hybrid] run function eiv2:boss_spawn_hybrid
execute if score #alive_hybrid e2_state matches 1 as @e[tag=e2_boss_hybrid,limit=1] at @s run function eiv2:boss_ai_hybrid
execute if score #gt e2_state matches 0 if score #alive_phys e2_state matches 1 positioned 1070 85 94 if entity @a[distance=..80] unless entity @e[tag=e2_boss_phys] run function eiv2:boss_missing_phys
execute if score #gt e2_state matches 0 if score #alive_phys e2_state matches 0 run scoreboard players remove #t_phys e2_state 1
execute if score #alive_phys e2_state matches 1 if entity @e[tag=e2_boss_phys] run scoreboard players add #bage_phys e2_state 1
execute if score #gt e2_state matches 0 if score #alive_phys e2_state matches 1 if score #bage_phys e2_state matches 100.. as @e[tag=e2_boss_phys,limit=1] unless entity @a[distance=..40] run function eiv2:boss_missing_phys
execute if score #gt e2_state matches 0 if score #alive_phys e2_state matches 0 if score #t_phys e2_state matches ..0 positioned 1070 85 94 if entity @a[distance=..30] unless entity @e[tag=e2_drop_phys] run function eiv2:boss_spawn_phys
execute if score #alive_phys e2_state matches 1 as @e[tag=e2_boss_phys,limit=1] at @s run function eiv2:boss_ai_phys
execute if score #gt e2_state matches 0 if score #alive_baron e2_state matches 1 positioned 1040 71 283 if entity @a[distance=..80] unless entity @e[tag=e2_boss_baron] run function eiv2:boss_missing_baron
execute if score #gt e2_state matches 0 if score #alive_baron e2_state matches 0 run scoreboard players remove #t_baron e2_state 1
execute if score #alive_baron e2_state matches 1 if entity @e[tag=e2_boss_baron] run scoreboard players add #bage_baron e2_state 1
execute if score #gt e2_state matches 0 if score #alive_baron e2_state matches 1 if score #bage_baron e2_state matches 100.. as @e[tag=e2_boss_baron,limit=1] unless entity @a[distance=..40] run function eiv2:boss_missing_baron
execute if score #gt e2_state matches 0 if score #alive_baron e2_state matches 0 if score #t_baron e2_state matches ..0 positioned 1040 71 283 if entity @a[distance=..30] unless entity @e[tag=e2_drop_baron] run function eiv2:boss_spawn_baron
execute if score #alive_baron e2_state matches 1 as @e[tag=e2_boss_baron,limit=1] at @s run function eiv2:boss_ai_baron
execute if score #gt e2_state matches 0 if score #alive_raid e2_state matches 1 positioned 902 69 304 if entity @a[distance=..80] unless entity @e[tag=e2_boss_raid] run function eiv2:boss_missing_raid
execute if score #gt e2_state matches 0 if score #alive_raid e2_state matches 0 run scoreboard players remove #t_raid e2_state 1
execute if score #alive_raid e2_state matches 1 if entity @e[tag=e2_boss_raid] run scoreboard players add #bage_raid e2_state 1
execute if score #gt e2_state matches 0 if score #alive_raid e2_state matches 1 if score #bage_raid e2_state matches 100.. as @e[tag=e2_boss_raid,limit=1] unless entity @a[distance=..40] run function eiv2:boss_missing_raid
execute if score #gt e2_state matches 0 if score #alive_raid e2_state matches 0 if score #t_raid e2_state matches ..0 positioned 902 69 304 if entity @a[distance=..30] unless entity @e[tag=e2_drop_raid] run function eiv2:boss_spawn_raid
execute if score #alive_raid e2_state matches 1 as @e[tag=e2_boss_raid,limit=1] at @s run function eiv2:boss_ai_raid
