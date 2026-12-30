function eiv2:player_gear_stats
function eiv2:player_gap_aura
attribute @s minecraft:attack_speed base set 1024
scoreboard players operation @s e2_tmp = @s e2_lvl
scoreboard players operation @s e2_tmp -= #c1 e2_tmp
scoreboard players operation @s e2_tmp *= #c3 e2_tmp
scoreboard players operation @s e2_tmp += #c20 e2_tmp
scoreboard players operation @s e2_tmp += @s e2_ghp
execute store result storage e2:tmph hp int 1 run scoreboard players get @s e2_tmp
scoreboard players operation @s e2_mhpdisp = @s e2_tmp
function eiv2:player_sethp with storage e2:tmph
scoreboard players operation @s e2_mhpd = @s e2_mhpdisp
scoreboard players operation @s e2_mhp10 = @s e2_mhpdisp
scoreboard players operation @s e2_mhp10 *= #c10 e2_tmp
execute store result score @s e2_sat10 run data get entity @s saturationLevel 10
execute store result score @s e2_food run data get entity @s foodLevel 1
execute store result score @s e2_ph run data get entity @s Health 10
scoreboard players operation @s e2_tmp = @s e2_mhp10
scoreboard players operation @s e2_tmp /= #c2 e2_tmp
execute if score @s e2_ph matches 1.. run scoreboard players operation @s e2_pend += @s e2_tmp
execute unless score @s e2_trig matches 1.. run scoreboard players enable @s e2_trig
scoreboard players operation #mt e2_tmp = @s e2_mhpdisp
scoreboard players operation #mt e2_tmp *= #c10 e2_tmp
scoreboard players operation #over e2_tmp = @s e2_ph
scoreboard players operation #over e2_tmp -= #mt e2_tmp
execute store result storage e2:ovx v double 0.1 run scoreboard players get #over e2_tmp
execute if score #over e2_tmp matches 1.. run function eiv2:player_clamp_over with storage e2:ovx
execute at @s as @e[type=minecraft:chest_minecart,tag=e2_gui,distance=..7] run function eiv2:gui_draw
