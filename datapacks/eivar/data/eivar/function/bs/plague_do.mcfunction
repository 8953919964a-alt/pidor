scoreboard players set @s bsk 0
particle minecraft:witch ~ ~1.5 ~ 0.6 0.8 0.6 0.1 40
execute store result score #z tmp run random value 1..4
execute if score #z tmp matches 1 run effect give @a[distance=..16,gamemode=!spectator,gamemode=!creative] minecraft:poison 5 1
execute if score #z tmp matches 2 run effect give @a[distance=..16,gamemode=!spectator,gamemode=!creative] minecraft:nausea 5 1
execute if score #z tmp matches 3 run effect give @a[distance=..16,gamemode=!spectator,gamemode=!creative] minecraft:slowness 5 1
execute if score #z tmp matches 4 run effect give @a[distance=..16,gamemode=!spectator,gamemode=!creative] minecraft:weakness 5 1
