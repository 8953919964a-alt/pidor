scoreboard players set @s bsk 0
particle minecraft:witch ~ ~1.5 ~ 0.6 0.8 0.6 0.1 40
execute as @a[distance=..16,gamemode=!spectator,gamemode=!creative] unless predicate eivar:sneak run tag @s add defy
execute store result storage eivar:tmp a float 0.1 run attribute @s minecraft:attack_damage get 10
data modify storage eivar:tmp w set value '@a[tag=defy,distance=..24]'
function eivar:bs/dmg with storage eivar:tmp
tag @a remove defy
