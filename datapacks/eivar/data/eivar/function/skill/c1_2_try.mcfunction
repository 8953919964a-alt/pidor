execute if score @s cd2 matches 1.. run return run title @s actionbar {"text":"Вихрь: перезарядка","color":"red","italic":false}
execute if score @s mana matches ..34 run return run title @s actionbar {"text":"Не хватает маны","color":"blue","italic":false}
scoreboard players remove @s mana 35
scoreboard players set @s cd2 140
title @s actionbar {"text":"✦ Вихрь","color":"aqua","italic":false}
function eivar:skill/c1_2
