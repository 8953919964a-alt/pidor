advancement revoke @s only eiv2:combat/death
execute if score @s e2_mtype matches 21 run return run function eiv2:boss_death_mage
execute if score @s e2_mtype matches 22 run return run function eiv2:boss_death_hybrid
execute if score @s e2_mtype matches 23 run return run function eiv2:boss_death_phys
execute if score @s e2_mtype matches 24 run return run function eiv2:boss_death_baron
execute if score @s e2_mtype matches 25 run return run function eiv2:boss_death_raid
scoreboard players set #rxp e2_tmp 0
scoreboard players set #rmon e2_tmp 0
execute if score @s e2_mtype matches 1 run scoreboard players set #rxp e2_tmp 12
execute if score @s e2_mtype matches 1 run scoreboard players set #rmon e2_tmp 5
execute if score @s e2_mtype matches 2 run scoreboard players set #rxp e2_tmp 18
execute if score @s e2_mtype matches 2 run scoreboard players set #rmon e2_tmp 7
execute if score @s e2_mtype matches 3 run scoreboard players set #rxp e2_tmp 18
execute if score @s e2_mtype matches 3 run scoreboard players set #rmon e2_tmp 5
execute if score @s e2_mtype matches 4 run scoreboard players set #rxp e2_tmp 26
execute if score @s e2_mtype matches 4 run scoreboard players set #rmon e2_tmp 3
execute if score @s e2_mtype matches 5 run scoreboard players set #rxp e2_tmp 30
execute if score @s e2_mtype matches 5 run scoreboard players set #rmon e2_tmp 7
execute if score @s e2_mtype matches 6 run scoreboard players set #rxp e2_tmp 36
execute if score @s e2_mtype matches 6 run scoreboard players set #rmon e2_tmp 9
execute if score @s e2_mtype matches 7 run scoreboard players set #rxp e2_tmp 45
execute if score @s e2_mtype matches 7 run scoreboard players set #rmon e2_tmp 20
execute if score @s e2_mtype matches 8 run scoreboard players set #rxp e2_tmp 50
execute if score @s e2_mtype matches 8 run scoreboard players set #rmon e2_tmp 22
execute if score @s e2_mtype matches 9 run scoreboard players set #rxp e2_tmp 70
execute if score @s e2_mtype matches 9 run scoreboard players set #rmon e2_tmp 28
execute if score @s e2_mtype matches 10 run scoreboard players set #rxp e2_tmp 90
execute if score @s e2_mtype matches 10 run scoreboard players set #rmon e2_tmp 34
execute if score @s e2_mtype matches 11 run scoreboard players set #rxp e2_tmp 120
execute if score @s e2_mtype matches 11 run scoreboard players set #rmon e2_tmp 45
execute if score #rxp e2_tmp matches 1.. run scoreboard players operation @s e2_xp += #rxp e2_tmp
execute if score #rmon e2_tmp matches 1.. run scoreboard players operation @s e2_money += #rmon e2_tmp
execute if score #rxp e2_tmp matches 1.. run function eiv2:player_levelup_check
execute if score #rxp e2_tmp matches 1.. run tag @s add e2_killer
scoreboard players operation #hx e2_tmp = #rxp e2_tmp
scoreboard players operation #hx e2_tmp /= #c2 e2_tmp
scoreboard players operation #hm e2_tmp = #rmon e2_tmp
scoreboard players operation #hm e2_tmp /= #c2 e2_tmp
execute store result storage e2:tmph xp int 1 run scoreboard players get #hx e2_tmp
execute store result storage e2:tmph money int 1 run scoreboard players get #hm e2_tmp
execute if score #rxp e2_tmp matches 1.. as @a[distance=..32,limit=10,sort=nearest] unless entity @s[tag=e2_killer] run function eiv2:player_reward_half with storage e2:tmph
tag @s remove e2_killer
execute if score @s e2_qstage matches 1 if score @s e2_mtype matches 1..6 run function eiv2:quest_progress
execute if score @s e2_qstage matches 3 if score @s e2_mtype matches 7..8 run function eiv2:quest_progress
tag @s add e2_vac
schedule function eiv2:combat_vacuum 2t
scoreboard players set @s e2_mtype 0
