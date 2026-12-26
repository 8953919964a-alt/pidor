tp @s ~ ~ ~
execute store result entity @s Health float 0.1 run attribute @s minecraft:max_health get 10
scoreboard players set @s eng 0
