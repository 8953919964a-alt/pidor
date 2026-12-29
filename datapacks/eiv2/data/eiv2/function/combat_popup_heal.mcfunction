scoreboard players operation #pd e2_tmp = #heal e2_tmp
scoreboard players operation #pd e2_tmp /= #10 e2_state
execute store result storage e2:tmppop d int 1 run scoreboard players get #pd e2_tmp
data modify storage e2:tmppop sign set value "+"
data modify storage e2:tmppop c set value "green"
execute store result storage e2:tmppop off float 0.1 run random value -5..5
execute at @a[tag=e2_atk,limit=1] run function eiv2:combat_popup with storage e2:tmppop
particle minecraft:heart ~ ~1.9 ~ 0.3 0.2 0.3 0 1
