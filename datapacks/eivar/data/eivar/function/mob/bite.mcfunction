execute if score @s bite matches 1.. run return 0
scoreboard players set @s bite 20
execute store result storage eivar:tmp a float 0.1 run attribute @s minecraft:attack_damage get 10
function eivar:mob/bite2 with storage eivar:tmp
