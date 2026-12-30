execute store result score @s e2_ph run data get entity @s Health 10
execute if score @s e2_ph matches ..0 run scoreboard players set @s e2_vflag 0
execute if score @s e2_ph matches ..0 run return run scoreboard players set @s e2_pend 0
execute store result score #m e2_tmp run attribute @s minecraft:max_health get 10
execute if score @s e2_ph >= #m e2_tmp run scoreboard players set @s e2_vflag 0
execute if score @s e2_ph >= #m e2_tmp run return run scoreboard players set @s e2_pend 0
scoreboard players operation #add e2_tmp = @s e2_pend
scoreboard players operation #add e2_tmp /= #c10 e2_tmp
scoreboard players operation #d e2_tmp = @s e2_ph
scoreboard players operation #d e2_tmp += #add e2_tmp
scoreboard players operation #d e2_tmp < #m e2_tmp
scoreboard players operation #d e2_tmp -= #m e2_tmp
execute store result storage e2:hv d double 0.1 run scoreboard players get #d e2_tmp
function eiv2:combat_healmod with storage e2:hv
effect give @s minecraft:instant_health 1 5 true
scoreboard players operation #addx e2_tmp = #add e2_tmp
scoreboard players operation #addx e2_tmp *= #c10 e2_tmp
scoreboard players operation @s e2_pend -= #addx e2_tmp
scoreboard players set @s e2_hst 2
scoreboard players operation #appl e2_tmp = #d e2_tmp
scoreboard players operation #appl e2_tmp += #m e2_tmp
scoreboard players operation #appl e2_tmp -= @s e2_ph
execute if score @s e2_vflag matches 1 if score #appl e2_tmp matches 1.. run scoreboard players operation @s e2_heal100 = #appl e2_tmp
execute if score @s e2_vflag matches 1 if score #appl e2_tmp matches 1.. run scoreboard players operation @s e2_heal100 *= #c10 e2_tmp
execute if score @s e2_vflag matches 1 if score #appl e2_tmp matches 1.. run scoreboard players set @s e2_hflash 3
execute if score @s e2_vflag matches 1 if score #appl e2_tmp matches 1.. run particle minecraft:heart ~ ~1.9 ~ 0.3 0.2 0.3 0 1
scoreboard players set @s e2_vflag 0
