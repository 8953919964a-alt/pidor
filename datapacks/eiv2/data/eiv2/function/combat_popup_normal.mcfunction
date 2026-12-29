scoreboard players operation #pd e2_tmp = #wdp e2_tmp
scoreboard players operation #pd e2_tmp += #wdm e2_tmp
scoreboard players operation #pd e2_tmp /= #10 e2_state
execute if score #pd e2_tmp matches ..0 run scoreboard players set #pd e2_tmp 1
execute store result storage e2:tmppop d int 1 run scoreboard players get #pd e2_tmp
data modify storage e2:tmppop sign set value "-"
data modify storage e2:tmppop c set value "white"
execute store result storage e2:tmppop off float 0.1 run random value -5..5
execute at @s run function eiv2:combat_popup with storage e2:tmppop
