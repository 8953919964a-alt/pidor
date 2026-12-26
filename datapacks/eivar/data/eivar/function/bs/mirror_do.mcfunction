scoreboard players set @s bsk 0
particle minecraft:witch ~ ~1.5 ~ 0.6 0.8 0.6 0.1 40
summon minecraft:marker ~ ~ ~ {Tags:["swp"]}
tp @s @a[distance=..16,limit=1,sort=random,gamemode=!spectator,gamemode=!creative]
execute if entity @s at @s run tp @p[gamemode=!spectator,gamemode=!creative] @e[type=marker,tag=swp,limit=1]
kill @e[type=marker,tag=swp]
