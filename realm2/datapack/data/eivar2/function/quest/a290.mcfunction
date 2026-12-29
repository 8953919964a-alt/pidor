execute unless score @s lvl matches 88.. run return run tellraw @s ["",{"text":"Нужен уровень 88.","color":"red"}]
execute if entity @s[tag=r2q290d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q290a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q290a
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Сбор: ender pearl","color":"aqua","bold":true},{"text":"  —  ","color":"gray"},{"text":"Принеси 16 × ender pearl.","color":"white"}]
