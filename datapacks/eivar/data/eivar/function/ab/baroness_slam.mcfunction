particle minecraft:explosion ~ ~0.5 ~ 2.5 0.5 2.5 0 30 force
playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 1 0.7
execute store result storage eivar:tmp bd.d float 0.1 run attribute @e[tag=b_baroness,limit=1] minecraft:attack_damage get 10
data modify storage eivar:tmp bd.r set value 5
function eivar:boss/baroness/dmg with storage eivar:tmp bd
