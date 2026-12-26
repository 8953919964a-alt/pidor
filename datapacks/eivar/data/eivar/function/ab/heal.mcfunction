execute store result score #h tmp run data get entity @s Health 10
execute store result score #m tmp run attribute @s minecraft:max_health get 10
scoreboard players operation #q tmp = #m tmp
scoreboard players set #20 mx 20
scoreboard players operation #q tmp /= #20 mx
scoreboard players operation #h tmp += #q tmp
scoreboard players operation #h tmp < #m tmp
execute store result entity @s Health float 0.1 run scoreboard players get #h tmp
