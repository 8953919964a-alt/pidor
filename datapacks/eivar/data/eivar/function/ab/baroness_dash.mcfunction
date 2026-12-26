execute unless score @e[tag=b_baroness,limit=1] eng matches 1.. unless entity @a[distance=..8,gamemode=!spectator,gamemode=!creative] run return 0
execute unless entity @a[distance=..24,gamemode=!spectator,gamemode=!creative] run return 0
title @a[distance=..30] actionbar {"text":"⚠ Кровавый рывок!","color":"red","italic":false,"bold":true}
execute at @p rotated ~ 0 positioned ^ ^ ^3 if block ~ ~ ~ #minecraft:replaceable run tp @e[tag=b_baroness,limit=1] ~ ~ ~
execute at @p rotated ~ 0 positioned ^ ^ ^3 if block ~ ~ ~ #minecraft:replaceable run particle minecraft:large_smoke ~ ~1 ~ 0.6 1 0.6 0.02 30
