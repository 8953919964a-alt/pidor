scoreboard players add @s r2ait 1
execute if score @s r2ait matches 6 run function eivar2:ability/flame_burst {radius:6,dmg:227.3}
execute if score @s r2ait matches 12 run function eivar2:ability/frost_nova {radius:8,dmg:181.8}
execute if score @s r2ait matches 18 run function eivar2:ability/void_grasp {radius:10,dmg:136.4}
execute if score @s r2ait matches 24 run function eivar2:ability/summon {radius:12,dmg:113.7}
execute if score @s r2ait matches 24.. run scoreboard players set @s r2ait 0
