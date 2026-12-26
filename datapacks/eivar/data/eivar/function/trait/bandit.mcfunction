scoreboard players set @s abcd 9
execute if entity @s[tag=elite] run scoreboard players set @s abcd 6
title @a[distance=..16] actionbar {"text":"Ярость","color":"light_purple","italic":false}
effect give @s minecraft:speed 4 1
effect give @s minecraft:strength 4 0
