execute if score @s e2_mtype matches 21..25 run return 0
execute if score @s e2_mtype matches 1 run data modify storage e2:tmp xp set value 12
execute if score @s e2_mtype matches 1 run data modify storage e2:tmp money set value 5
execute if score @s e2_mtype matches 2 run data modify storage e2:tmp xp set value 18
execute if score @s e2_mtype matches 2 run data modify storage e2:tmp money set value 7
execute if score @s e2_mtype matches 3 run data modify storage e2:tmp xp set value 18
execute if score @s e2_mtype matches 3 run data modify storage e2:tmp money set value 5
execute if score @s e2_mtype matches 4 run data modify storage e2:tmp xp set value 26
execute if score @s e2_mtype matches 4 run data modify storage e2:tmp money set value 3
execute if score @s e2_mtype matches 5 run data modify storage e2:tmp xp set value 30
execute if score @s e2_mtype matches 5 run data modify storage e2:tmp money set value 7
execute if score @s e2_mtype matches 6 run data modify storage e2:tmp xp set value 36
execute if score @s e2_mtype matches 6 run data modify storage e2:tmp money set value 9
execute if score @s e2_mtype matches 7 run data modify storage e2:tmp xp set value 95
execute if score @s e2_mtype matches 7 run data modify storage e2:tmp money set value 26
execute if score @s e2_mtype matches 8 run data modify storage e2:tmp xp set value 115
execute if score @s e2_mtype matches 8 run data modify storage e2:tmp money set value 32
execute if score @s e2_mtype matches 9 run data modify storage e2:tmp xp set value 125
execute if score @s e2_mtype matches 9 run data modify storage e2:tmp money set value 30
execute if score @s e2_mtype matches 10 run data modify storage e2:tmp xp set value 185
execute if score @s e2_mtype matches 10 run data modify storage e2:tmp money set value 48
execute if score @s e2_mtype matches 11 run data modify storage e2:tmp xp set value 270
execute if score @s e2_mtype matches 11 run data modify storage e2:tmp money set value 65
execute if score @s e2_mtype matches 1..11 run function eiv2:player/reward with storage e2:tmp
execute if score @s e2_qstage matches 3 if score @s e2_mtype matches 1..6 run function eiv2:quest/progress
execute if score @s e2_qstage matches 4 if score @s e2_mtype matches 8 run function eiv2:quest/progress
scoreboard players set @s e2_mtype 0
