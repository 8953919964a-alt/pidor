loot give @s loot eivar:node/mithril
execute if score @s mine matches 30.. if predicate eivar:half run loot give @s loot eivar:node/mithril
scoreboard players add @s mine 1
scoreboard players add @s xp 8
title @s actionbar ["",{"text":"Горное дело ","color":"aqua","italic":false},{"score":{"name":"@s","objective":"mine"},"color":"yellow"}]
