scoreboard players add @s e2_xp 4000
scoreboard players add @s e2_money 1200
scoreboard players add @s e2_pit_hybrid 1
execute if score @s e2_pit_hybrid e2_state matches 8.. run function eiv2:boss_pity_hybrid
execute if score @s e2_qstage matches 5 run function eiv2:quest_progress
function eiv2:player_levelup_check
