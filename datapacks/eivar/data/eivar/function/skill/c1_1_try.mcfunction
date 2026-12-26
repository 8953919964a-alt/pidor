execute if score @s cd1 matches 1.. run return run title @s actionbar {"text":"Рывок: перезарядка","color":"red","italic":false}
execute if score @s mana matches ..19 run return run title @s actionbar {"text":"Не хватает маны","color":"blue","italic":false}
scoreboard players remove @s mana 20
scoreboard players set @s cd1 80
title @s actionbar {"text":"✦ Рывок","color":"aqua","italic":false}
function eivar:skill/c1_1
