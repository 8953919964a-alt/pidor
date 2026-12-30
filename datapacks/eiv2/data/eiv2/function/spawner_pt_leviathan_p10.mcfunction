execute store result score #c e2_tmp if entity @e[tag=e2sp_leviathan_p10]
execute if score #c e2_tmp matches 2.. run scoreboard players set #spt_leviathan_p10 e2_state 30
execute if score #c e2_tmp matches 2.. run return 0
execute if score #spt_leviathan_p10 e2_state matches 1.. run scoreboard players remove #spt_leviathan_p10 e2_state 1
execute if score #spt_leviathan_p10 e2_state matches 1.. run return 0
execute if score #c e2_tmp matches ..1 unless entity @a[distance=..7] unless entity @e[tag=e2_drop_leviathan_p10] run function eiv2:mob_spawn_leviathan_p10
