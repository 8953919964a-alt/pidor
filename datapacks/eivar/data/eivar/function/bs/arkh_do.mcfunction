scoreboard players set @s bsk 0
particle minecraft:witch ~ ~1.5 ~ 0.6 0.8 0.6 0.1 40
effect give @a[distance=..16,gamemode=!spectator,gamemode=!creative] minecraft:nausea 6 0
spreadplayers ~ ~ 2 7 false @a[distance=..16,gamemode=!spectator,gamemode=!creative]
execute store result storage eivar:tmp a float 0.03 run attribute @s minecraft:attack_damage get 10
data modify storage eivar:tmp w set value '@a[distance=..16,gamemode=!spectator,gamemode=!creative]'
function eivar:bs/dmg with storage eivar:tmp
