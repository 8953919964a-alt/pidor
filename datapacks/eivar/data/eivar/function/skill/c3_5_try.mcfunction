execute if score @s cd5 matches 1.. run return run title @s actionbar {"text":"Разлом небес: перезарядка","color":"red","italic":false}
execute if score @s mana matches ..89 run return run title @s actionbar {"text":"Не хватает маны","color":"blue","italic":false}
scoreboard players remove @s mana 90
scoreboard players set @s cd5 1200
title @s actionbar {"text":"✦ Разлом небес","color":"gold","italic":false}
function eivar:skill/c3_5
