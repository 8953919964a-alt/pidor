execute store result score #m tmp run attribute @s minecraft:max_health get 10
execute store result score #h tmp run data get entity @s Health 10
scoreboard players operation #m tmp -= #h tmp
scoreboard players operation @s vshow < #m tmp
execute unless score @s vshow matches 1.. run return run scoreboard players set @s vshow 0
scoreboard players operation @s vnum = @s vshow
scoreboard players set @s vshow 0
scoreboard players set @s vt 30
function eivar:hud/bar
