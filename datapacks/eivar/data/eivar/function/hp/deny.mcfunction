execute store result entity @s Health float 0.1 run scoreboard players get @s mhp
scoreboard players operation @s cur = @s mhp
title @a[tag=hitter,limit=1] actionbar {"text":"Это оружие выше твоего уровня!","color":"red"}
