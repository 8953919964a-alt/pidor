scoreboard players add @s e2_xp 3200
scoreboard players add @s e2_money 900
scoreboard players add @s e2_pit_mage 1
execute if score @s e2_pit_mage e2_state matches 8.. run function eiv2:boss_pity_mage
execute if score @s e2_qstage matches 5 run function eiv2:quest_progress
function eiv2:player_levelup_check
