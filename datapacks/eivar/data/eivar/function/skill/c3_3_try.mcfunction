execute if score @s cd3 matches 1.. run return run title @s actionbar {"text":"Метеор: перезарядка","color":"red","italic":false}
execute if score @s mana matches ..69 run return run title @s actionbar {"text":"Не хватает маны","color":"blue","italic":false}
scoreboard players remove @s mana 70
scoreboard players set @s cd3 500
title @s actionbar {"text":"✦ Метеор","color":"aqua","italic":false}
function eivar:skill/c3_3
