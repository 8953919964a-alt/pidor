loot give @s loot eivar:node/moonbell
execute if score @s herb matches 30.. if predicate eivar:half run loot give @s loot eivar:node/moonbell
scoreboard players add @s herb 1
scoreboard players add @s xp 8
title @s actionbar ["",{"text":"Травничество ","color":"aqua","italic":false},{"score":{"name":"@s","objective":"herb"},"color":"yellow"}]
