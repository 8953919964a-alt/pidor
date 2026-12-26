execute if score @s lcd matches 1.. run return run title @s actionbar {"text":"Прыжок: перезарядка","color":"red","italic":false}
scoreboard players set @s lcd 60
scoreboard players set @s lp 17
playsound minecraft:entity.breeze.jump player @s
particle minecraft:cloud ~ ~0.2 ~ 0.4 0.1 0.4 0.05 25
