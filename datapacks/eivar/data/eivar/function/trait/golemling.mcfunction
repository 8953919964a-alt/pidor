scoreboard players set @s abcd 9
execute if entity @s[tag=elite] run scoreboard players set @s abcd 6
title @a[distance=..16] actionbar {"text":"Каменная кожа","color":"light_purple","italic":false}
effect give @s minecraft:resistance 3 1
particle minecraft:wax_off ~ ~0.5 ~ 0.4 0.4 0.4 0.1 20
