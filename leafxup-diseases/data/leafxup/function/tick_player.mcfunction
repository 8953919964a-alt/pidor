# один тик одного игрока
execute unless score @s ld_joined matches 1 run function leafxup:init_player
execute unless score @s ld_interval matches 1.. run scoreboard players operation @s ld_interval = #interval ld_var
execute unless score @s ld_time matches 0.. run scoreboard players operation @s ld_time = @s ld_interval
execute if score @s ld_next matches 1.. run function leafxup:triggers/next
execute if score @s ld_list matches 1.. run function leafxup:triggers/list
execute if score @s ld_reset matches 1.. run function leafxup:triggers/reset
execute if score @s ld_pause matches 1.. run function leafxup:triggers/pause
execute if score @s ld_upgrade matches 1.. run function leafxup:triggers/upgrade
execute if score @s ld_min1 matches 1.. run function leafxup:triggers/min1
execute if score @s ld_min10 matches 1.. run function leafxup:triggers/min10
scoreboard players enable @s ld_next
scoreboard players enable @s ld_list
scoreboard players enable @s ld_reset
scoreboard players enable @s ld_pause
scoreboard players enable @s ld_upgrade
scoreboard players enable @s ld_min1
scoreboard players enable @s ld_min10
execute unless score #paused ld_var matches 1 run scoreboard players remove @s ld_time 1
execute unless score #paused ld_var matches 1 if score @s ld_time matches ..0 run function leafxup:give_random_and_reset
execute if score @s ld_ocd matches 1 run function leafxup:ocd/tick
execute if score @s ld_seiz_cd matches 1.. run scoreboard players remove @s ld_seiz_cd 1
execute if score @s ld_park matches 1 run function leafxup:effects/park_tick
function leafxup:stats/tick
scoreboard players add @s ld_sec_tick 1
execute if score @s ld_sec_tick matches 20.. run function leafxup:effects/second
