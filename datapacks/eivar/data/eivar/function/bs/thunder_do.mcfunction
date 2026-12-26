scoreboard players set @s bsk 0
particle minecraft:witch ~ ~1.5 ~ 0.6 0.8 0.6 0.1 40
execute store result storage eivar:tmp a float 0.08 run attribute @s minecraft:attack_damage get 10
data modify storage eivar:tmp w set value '@a[distance=5..16,gamemode=!spectator,gamemode=!creative]'
function eivar:bs/dmg with storage eivar:tmp
