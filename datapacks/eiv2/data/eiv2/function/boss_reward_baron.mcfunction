scoreboard players add @s e2_xp 9500
scoreboard players add @s e2_money 3000
scoreboard players add @s e2_pit_baron 1
execute if score @s e2_pit_baron e2_state matches 8.. run function eiv2:boss_pity_baron
execute if score @s e2_qstage matches 6 run function eiv2:quest_progress
function eiv2:player_levelup_check
