scoreboard players add @s r2ait 1
execute if score @s r2ait matches 6 run function eivar2:ability/flame_burst {radius:6,dmg:64.8}
execute if score @s r2ait matches 12 run function eivar2:ability/frost_nova {radius:8,dmg:51.8}
execute if score @s r2ait matches 18 run function eivar2:ability/void_grasp {radius:10,dmg:38.9}
execute if score @s r2ait matches 24.. run scoreboard players set @s r2ait 0
