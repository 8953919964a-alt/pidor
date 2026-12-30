advancement revoke @s only eiv2:combat/death
execute if score @s e2_mtype matches 21 run return run function eiv2:boss_death_mage
execute if score @s e2_mtype matches 22 run return run function eiv2:boss_death_hybrid
execute if score @s e2_mtype matches 23 run return run function eiv2:boss_death_phys
execute if score @s e2_mtype matches 24 run return run function eiv2:boss_death_baron
execute if score @s e2_mtype matches 25 run return run function eiv2:boss_death_raid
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
execute if score @s e2_mtype matches 7 run data modify storage e2:tmp xp set value 45
execute if score @s e2_mtype matches 7 run data modify storage e2:tmp money set value 20
execute if score @s e2_mtype matches 8 run data modify storage e2:tmp xp set value 50
execute if score @s e2_mtype matches 8 run data modify storage e2:tmp money set value 22
execute if score @s e2_mtype matches 9 run data modify storage e2:tmp xp set value 70
execute if score @s e2_mtype matches 9 run data modify storage e2:tmp money set value 28
execute if score @s e2_mtype matches 10 run data modify storage e2:tmp xp set value 90
execute if score @s e2_mtype matches 10 run data modify storage e2:tmp money set value 34
execute if score @s e2_mtype matches 11 run data modify storage e2:tmp xp set value 120
execute if score @s e2_mtype matches 11 run data modify storage e2:tmp money set value 45
execute if score @s e2_mtype matches 1..11 run function eiv2:player_reward with storage e2:tmp
execute if score @s e2_qstage matches 1 if score @s e2_mtype matches 1..6 run function eiv2:quest_progress
execute if score @s e2_qstage matches 3 if score @s e2_mtype matches 7..8 run function eiv2:quest_progress
tag @s add e2_vac
schedule function eiv2:combat_vacuum 2t
scoreboard players set @s e2_mtype 0
