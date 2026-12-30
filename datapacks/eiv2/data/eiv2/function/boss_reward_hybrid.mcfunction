scoreboard players set #bk e2_tmp 2
scoreboard players operation #bk0 e2_tmp = #bk e2_tmp
scoreboard players operation #q e2_tmp = @s e2_bk
scoreboard players operation #q e2_tmp /= #bk0 e2_tmp
scoreboard players operation #q e2_tmp %= #c2 e2_tmp
scoreboard players operation #bk e2_tmp = #q e2_tmp
scoreboard players operation #bk e2_tmp *= #bk0 e2_tmp
execute if score #bk e2_tmp matches 0 run scoreboard players add @s e2_xp 650
execute if score #bk e2_tmp matches 0 run scoreboard players add @s e2_money 400
execute if score #bk e2_tmp matches 1.. run scoreboard players add @s e2_xp 130
execute if score #bk e2_tmp matches 1.. run scoreboard players add @s e2_money 133
scoreboard players set #bk e2_tmp 2
scoreboard players operation #q e2_tmp = @s e2_bk
scoreboard players operation #q e2_tmp /= #bk e2_tmp
scoreboard players operation #q e2_tmp %= #c2 e2_tmp
execute if score #q e2_tmp matches 0 run scoreboard players operation @s e2_bk += #bk e2_tmp
scoreboard players add @s e2_pit_hybrid e2_state 1
execute if score @s e2_pit_hybrid e2_state matches 8.. run function eiv2:boss_pity_hybrid
execute if score @s e2_qstage matches 5 run function eiv2:quest_progress
function eiv2:player_levelup_check
tag @s add e2_vac
schedule function eiv2:combat_vacuum 2t
