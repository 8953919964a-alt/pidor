scoreboard players add @s r2ait 1
execute if score @s r2ait matches 6 run function eivar2:ability/flame_burst {radius:6,dmg:92.0}
execute if score @s r2ait matches 12 run function eivar2:ability/frost_nova {radius:8,dmg:73.6}
execute if score @s r2ait matches 18 run function eivar2:ability/void_grasp {radius:10,dmg:55.2}
execute if score @s r2ait matches 24.. run scoreboard players set @s r2ait 0
