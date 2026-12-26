execute if score @s cd1 matches 1.. run return run title @s actionbar {"text":"Огненный шар: перезарядка","color":"red","italic":false}
execute if score @s mana matches ..24 run return run title @s actionbar {"text":"Не хватает маны","color":"blue","italic":false}
scoreboard players remove @s mana 25
scoreboard players set @s cd1 60
title @s actionbar {"text":"✦ Огненный шар","color":"aqua","italic":false}
function eivar:skill/c3_1
