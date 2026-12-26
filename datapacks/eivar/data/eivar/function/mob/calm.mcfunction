scoreboard players set @s calm 0
execute store result score #h tmp run data get entity @s Health 10
execute store result score #m tmp run attribute @s minecraft:max_health get 10
execute if score #h tmp >= #m tmp run return 0
execute store result entity @s Health float 0.1 run scoreboard players get #m tmp
scoreboard players operation @s cur = #m tmp
scoreboard players operation @s mhp = #m tmp
function eivar:hp/name
particle minecraft:heart ~ ~1.5 ~ 0.4 0.4 0.4 0 6
