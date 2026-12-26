execute if score @s cd4 matches 1.. run return run title @s actionbar {"text":"Круг жизни: перезарядка","color":"red","italic":false}
execute if score @s mana matches ..44 run return run title @s actionbar {"text":"Не хватает маны","color":"blue","italic":false}
scoreboard players remove @s mana 45
scoreboard players set @s cd4 400
title @s actionbar {"text":"✦ Круг жизни","color":"gold","italic":false}
function eivar:skill/c3_4
