scoreboard players remove @s pool 40
effect give @s instant_health 1 0
particle minecraft:heart ~ ~1.8 ~ 0.4 0.2 0.4 0 3
execute if score @s pool matches 40.. run function eivar:hp/leech
