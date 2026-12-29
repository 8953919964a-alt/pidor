execute unless score @s lvl matches 86.. run return run tellraw @s ["",{"text":"Нужен уровень 86.","color":"red"}]
execute if entity @s[tag=r2q289d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q289a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q289a
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Сбор: blaze rod","color":"aqua","bold":true},{"text":"  —  ","color":"gray"},{"text":"Принеси 12 × blaze rod.","color":"white"}]
