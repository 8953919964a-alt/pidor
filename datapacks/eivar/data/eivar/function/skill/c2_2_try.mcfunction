execute if score @s cd2 matches 1.. run return run title @s actionbar {"text":"Отскок: перезарядка","color":"red","italic":false}
execute if score @s mana matches ..14 run return run title @s actionbar {"text":"Не хватает маны","color":"blue","italic":false}
scoreboard players remove @s mana 15
scoreboard players set @s cd2 100
title @s actionbar {"text":"✦ Отскок","color":"aqua","italic":false}
function eivar:skill/c2_2
