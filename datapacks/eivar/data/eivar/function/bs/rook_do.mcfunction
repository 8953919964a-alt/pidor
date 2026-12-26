scoreboard players set @s bsk 0
particle minecraft:witch ~ ~1.5 ~ 0.6 0.8 0.6 0.1 40
scoreboard players remove @a[distance=..16,scores={money=10..},gamemode=!creative] money 10
execute store result storage eivar:tmp a float 0.03 run attribute @s minecraft:attack_damage get 10
data modify storage eivar:tmp w set value '@a[distance=..16,gamemode=!spectator,gamemode=!creative]'
function eivar:bs/dmg with storage eivar:tmp
