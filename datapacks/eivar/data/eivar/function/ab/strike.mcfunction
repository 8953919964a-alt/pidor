scoreboard players add @s life 1
particle minecraft:dust{color:[1.0,0.2,0.1],scale:1.6} ~ ~0.1 ~ 1.1 0.05 1.1 0 12 force
execute if score @s life matches 30.. run function eivar:ab/boom
