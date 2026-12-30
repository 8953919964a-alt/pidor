execute unless score @s e2_loadid = #loadn e2_state run function eiv2:player_reset
execute unless score @s e2_lvl matches 1.. run function eiv2:player_init
execute store result score @s e2_ph run data get entity @s Health 10
execute if score @s e2_hst matches 1.. run scoreboard players remove @s e2_hst 1
execute if score @s e2_hst matches 0 run function eiv2:combat_heal_done
execute if score @s e2_pend matches 10.. unless score @s e2_hst matches 1.. run function eiv2:combat_heal_apply
scoreboard players operation @s e2_rega += @s e2_mhp10
scoreboard players operation #rf e2_tmp = @s e2_rega
scoreboard players operation #rf e2_tmp /= #c40 e2_tmp
execute if score #rf e2_tmp matches 1.. run scoreboard players operation @s e2_rega %= #c40 e2_tmp
execute if score #rf e2_tmp matches 1.. if score @s e2_ph matches 1.. run scoreboard players operation @s e2_pend += #rf e2_tmp
execute if score @s e2_ph matches 1.. run function eiv2:player_regen_food
execute if score @s e2_rc matches 1.. run function eiv2:npc_interact
execute if score @s e2_rc matches 1.. run scoreboard players set @s e2_rc 0
execute unless score @s e2_trig matches 1.. run scoreboard players enable @s e2_trig
execute if score @s e2_trig matches 1.. run function eiv2:admin_menu
execute if score @s e2_trig matches 1.. run scoreboard players set @s e2_trig 0
execute if score #gt e2_state matches 0 run function eiv2:player_tick20
execute if score #gt e2_state matches 0 run function eiv2:hud_bar
execute if score #gt e2_state matches 0 run function eiv2:hud_quest
execute if score @s e2_hintcd matches 1.. run scoreboard players remove @s e2_hintcd 1
