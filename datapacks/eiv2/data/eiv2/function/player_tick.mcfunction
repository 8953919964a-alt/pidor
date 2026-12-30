execute unless score @s e2_loadid = #loadn e2_state run function eiv2:player_reset
execute unless score @s e2_lvl matches 1.. run function eiv2:player_init
execute store result score @s e2_ph run data get entity @s Health 10
scoreboard players operation @s e2_rega += @s e2_mhpd
scoreboard players operation #rapp e2_tmp = @s e2_rega
scoreboard players operation #rapp e2_tmp /= #c40 e2_tmp
execute if score #rapp e2_tmp matches 1.. run scoreboard players operation @s e2_rega %= #c40 e2_tmp
execute if score #rapp e2_tmp matches 1.. if score @s e2_ph matches 1.. run scoreboard players operation @s e2_ph += #rapp e2_tmp
execute if score #rapp e2_tmp matches 1.. if score @s e2_ph matches 1.. store result score #rmax e2_tmp run attribute @s minecraft:max_health get 10
execute if score #rapp e2_tmp matches 1.. if score @s e2_ph matches 1.. if score @s e2_ph > #rmax e2_tmp run scoreboard players operation @s e2_ph = #rmax e2_tmp
execute if score #rapp e2_tmp matches 1.. if score @s e2_ph matches 1.. store result entity @s Health double 0.1 run scoreboard players get @s e2_ph
execute if score @s e2_rc matches 1.. run function eiv2:npc_interact
execute if score @s e2_rc matches 1.. run scoreboard players set @s e2_rc 0
execute unless score @s e2_trig matches 1.. run scoreboard players enable @s e2_trig
execute if score @s e2_trig matches 1.. run function eiv2:admin_menu
execute if score @s e2_trig matches 1.. run scoreboard players set @s e2_trig 0
execute if score #gt e2_state matches 0 run function eiv2:player_tick20
execute if score #gt e2_state matches 0 run function eiv2:hud_bar
execute if score #gt e2_state matches 0 run function eiv2:hud_quest
execute if score @s e2_hintcd matches 1.. run scoreboard players remove @s e2_hintcd 1
