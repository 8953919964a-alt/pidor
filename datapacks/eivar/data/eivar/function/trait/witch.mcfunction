scoreboard players set @s abcd 9
execute if entity @s[tag=elite] run scoreboard players set @s abcd 6
title @a[distance=..16] actionbar {"text":"Лечит своих","color":"light_purple","italic":false}
execute as @e[tag=mob,tag=!boss,distance=..8] at @s run function eivar:trait/healed
