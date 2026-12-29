scoreboard players add @s e2_xp 9500
scoreboard players add @s e2_money 3000
scoreboard players add @s e2_pit_baron 1
execute if score @s e2_pit_baron e2_state matches 8.. run function eiv2:boss/pity_baron
execute if score @s e2_qstage matches 6 run function eiv2:quest/progress
function eiv2:player/levelup_check
