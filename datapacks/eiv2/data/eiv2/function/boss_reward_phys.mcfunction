scoreboard players add @s e2_xp 5000
scoreboard players add @s e2_money 1500
scoreboard players add @s e2_pit_phys 1
execute if score @s e2_pit_phys e2_state matches 8.. run function eiv2:boss_pity_phys
execute if score @s e2_qstage matches 5 run function eiv2:quest_progress
function eiv2:player_levelup_check
