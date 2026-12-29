execute unless score @s lvl matches 46.. run return run tellraw @s ["",{"text":"Нужен уровень 46.","color":"red"}]
execute if entity @s[tag=r2q110d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q110a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q110a
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Сбор: spider eye","color":"aqua","bold":true},{"text":"  —  ","color":"gray"},{"text":"Принеси 16 × spider eye.","color":"white"}]
