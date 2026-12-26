execute store result score #bh tmp run data get entity @s Health 10
execute store result score #bm tmp run attribute @s minecraft:max_health get 10
scoreboard players operation #bh tmp += #vh tmp
scoreboard players operation #bh tmp < #bm tmp
execute store result entity @s Health float 0.1 run scoreboard players get #bh tmp
