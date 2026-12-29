execute if score #alive_mage e2_state matches 1 unless entity @e[tag=e2_boss_mage] run function eiv2:boss/death_mage
execute if score #alive_mage e2_state matches 0 run scoreboard players remove #t_mage e2_state 1
execute if score #alive_mage e2_state matches 0 if score #t_mage e2_state matches ..0 run function eiv2:boss/spawn_mage
execute as @e[tag=e2_boss_mage,limit=1] at @s run function eiv2:boss/ai_mage
execute if score #alive_hybrid e2_state matches 1 unless entity @e[tag=e2_boss_hybrid] run function eiv2:boss/death_hybrid
execute if score #alive_hybrid e2_state matches 0 run scoreboard players remove #t_hybrid e2_state 1
execute if score #alive_hybrid e2_state matches 0 if score #t_hybrid e2_state matches ..0 run function eiv2:boss/spawn_hybrid
execute as @e[tag=e2_boss_hybrid,limit=1] at @s run function eiv2:boss/ai_hybrid
execute if score #alive_phys e2_state matches 1 unless entity @e[tag=e2_boss_phys] run function eiv2:boss/death_phys
execute if score #alive_phys e2_state matches 0 run scoreboard players remove #t_phys e2_state 1
execute if score #alive_phys e2_state matches 0 if score #t_phys e2_state matches ..0 run function eiv2:boss/spawn_phys
execute as @e[tag=e2_boss_phys,limit=1] at @s run function eiv2:boss/ai_phys
execute if score #alive_baron e2_state matches 1 unless entity @e[tag=e2_boss_baron] run function eiv2:boss/death_baron
execute if score #alive_baron e2_state matches 0 run scoreboard players remove #t_baron e2_state 1
execute if score #alive_baron e2_state matches 0 if score #t_baron e2_state matches ..0 run function eiv2:boss/spawn_baron
execute as @e[tag=e2_boss_baron,limit=1] at @s run function eiv2:boss/ai_baron
execute if score #alive_raid e2_state matches 1 unless entity @e[tag=e2_boss_raid] run function eiv2:boss/death_raid
execute if score #alive_raid e2_state matches 0 run scoreboard players remove #t_raid e2_state 1
execute if score #alive_raid e2_state matches 0 if score #t_raid e2_state matches ..0 run function eiv2:boss/spawn_raid
execute as @e[tag=e2_boss_raid,limit=1] at @s run function eiv2:boss/ai_raid
