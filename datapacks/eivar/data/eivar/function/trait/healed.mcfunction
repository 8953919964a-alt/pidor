execute store result score #h tmp run data get entity @s Health 10
execute store result score #m tmp run attribute @s minecraft:max_health get 2
scoreboard players operation #h tmp += #m tmp
execute store result entity @s Health float 0.1 run scoreboard players get #h tmp
