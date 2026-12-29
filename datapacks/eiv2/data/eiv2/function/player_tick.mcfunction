execute unless score @s e2_lvl matches 1.. run function eiv2:player_init
execute store result score @s e2_ph run data get entity @s Health 10
execute if score @s e2_rc matches 1.. run function eiv2:npc_interact
execute if score @s e2_rc matches 1.. run scoreboard players set @s e2_rc 0
execute unless score @s e2_trig matches 1.. run scoreboard players enable @s e2_trig
execute if score @s e2_trig matches 1.. run function eiv2:admin_menu
execute if score @s e2_trig matches 1.. run scoreboard players set @s e2_trig 0
execute if score #gt e2_state matches 0 run function eiv2:player_tick20
execute if score #gt e2_state matches 0 run function eiv2:hud_bar with storage e2:hud
execute if score #gt e2_state matches 0 run function eiv2:hud_quest
