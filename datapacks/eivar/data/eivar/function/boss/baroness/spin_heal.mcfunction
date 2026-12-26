scoreboard players set #hv tmp 0
execute store result score #hv tmp run scoreboard players get @s vamp
scoreboard players set #fa tmp 80
scoreboard players operation #fa tmp *= #hv tmp
scoreboard players operation #fa tmp /= #100 mx
scoreboard players operation @s pend += #fa tmp
execute if score #fa tmp matches 1.. run scoreboard players operation @s vshow += #fa tmp
execute if score #fa tmp matches 1.. at @s run particle minecraft:heart ~ ~1.9 ~ 0.3 0.2 0.3 0 3
tag @s remove bspin
