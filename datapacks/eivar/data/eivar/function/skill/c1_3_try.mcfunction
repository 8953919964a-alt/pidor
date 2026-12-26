execute if score @s cd3 matches 1.. run return run title @s actionbar {"text":"Боевой клич: перезарядка","color":"red","italic":false}
execute if score @s mana matches ..59 run return run title @s actionbar {"text":"Не хватает маны","color":"blue","italic":false}
scoreboard players remove @s mana 60
scoreboard players set @s cd3 600
title @s actionbar {"text":"✦ Боевой клич","color":"aqua","italic":false}
function eivar:skill/c1_3
