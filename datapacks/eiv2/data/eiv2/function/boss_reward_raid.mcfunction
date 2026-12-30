scoreboard players set #bk e2_tmp 16
scoreboard players operation #bk0 e2_tmp = #bk e2_tmp
scoreboard players operation #q e2_tmp = @s e2_bk
scoreboard players operation #q e2_tmp /= #bk0 e2_tmp
scoreboard players operation #q e2_tmp %= #c2 e2_tmp
scoreboard players operation #bk e2_tmp = #q e2_tmp
scoreboard players operation #bk e2_tmp *= #bk0 e2_tmp
execute if score #bk e2_tmp matches 0 run scoreboard players add @s e2_xp 2500
execute if score #bk e2_tmp matches 0 run scoreboard players add @s e2_money 3000
execute if score #bk e2_tmp matches 1.. run scoreboard players add @s e2_xp 500
execute if score #bk e2_tmp matches 1.. run scoreboard players add @s e2_money 1000
scoreboard players set #bk e2_tmp 16
scoreboard players operation #q e2_tmp = @s e2_bk
scoreboard players operation #q e2_tmp /= #bk e2_tmp
scoreboard players operation #q e2_tmp %= #c2 e2_tmp
execute if score #q e2_tmp matches 0 run scoreboard players operation @s e2_bk += #bk e2_tmp
scoreboard players add @s e2_pit_raid e2_state 1
execute if score @s e2_pit_raid e2_state matches 8.. run function eiv2:boss_pity_raid
scoreboard players add @s e2_raidkills 1
scoreboard players set #bit22 e2_tmp 4194304
scoreboard players operation #q e2_tmp = @s e2_recipes
scoreboard players operation #q e2_tmp /= #bit22 e2_tmp
scoreboard players operation #q e2_tmp %= #c2 e2_tmp
execute if score #q e2_tmp matches 0 run scoreboard players operation @s e2_recipes += #bit22 e2_tmp
tellraw @s [{"text":"🔓 Открыты рецепты артефактов у Алхимика!","color":"light_purple"}]
function eiv2:player_levelup_check
tag @s add e2_vac
schedule function eiv2:combat_vacuum 2t
