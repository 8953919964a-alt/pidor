scoreboard players set @s abcd 9
execute if entity @s[tag=elite] run scoreboard players set @s abcd 6
title @a[distance=..16] actionbar {"text":"Рывок","color":"light_purple","italic":false}
effect give @s minecraft:speed 2 3
