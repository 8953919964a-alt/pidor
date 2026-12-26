execute if score @s hst matches 0 store result score @s hpm run attribute @s minecraft:max_health get 10
scoreboard players operation #z tmp = @s hpm
scoreboard players set #10 mx 10
scoreboard players operation #z tmp /= #10 mx
execute if entity @s[tag=z_village] run scoreboard players operation @s pend += #z tmp
execute if entity @s[tag=z_city] run scoreboard players operation @s pend += #z tmp
