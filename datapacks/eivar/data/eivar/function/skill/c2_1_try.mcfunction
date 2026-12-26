execute if score @s cd1 matches 1.. run return run title @s actionbar {"text":"Пронзающий выстрел: перезарядка","color":"red","italic":false}
execute if score @s mana matches ..19 run return run title @s actionbar {"text":"Не хватает маны","color":"blue","italic":false}
scoreboard players remove @s mana 20
scoreboard players set @s cd1 70
title @s actionbar {"text":"✦ Пронзающий выстрел","color":"aqua","italic":false}
function eivar:skill/c2_1
