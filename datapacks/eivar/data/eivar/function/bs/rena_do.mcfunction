scoreboard players set @s bsk 0
particle minecraft:witch ~ ~1.5 ~ 0.6 0.8 0.6 0.1 40
effect give @a[distance=..16,gamemode=!spectator,gamemode=!creative] minecraft:weakness 6 1
effect give @s minecraft:speed 6 1
playsound minecraft:entity.wolf.howl hostile @a ~ ~ ~ 2 0.7
