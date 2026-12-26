execute if score @s cd4 matches 1.. run return run title @s actionbar {"text":"Теневой шаг: перезарядка","color":"red","italic":false}
execute if score @s mana matches ..34 run return run title @s actionbar {"text":"Не хватает маны","color":"blue","italic":false}
scoreboard players remove @s mana 35
scoreboard players set @s cd4 300
title @s actionbar {"text":"✦ Теневой шаг","color":"gold","italic":false}
function eivar:skill/c2_4
