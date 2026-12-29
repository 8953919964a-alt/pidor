execute unless score @s lvl matches 52.. run return run tellraw @s ["",{"text":"Нужен уровень 52.","color":"red"}]
execute if entity @s[tag=r2q112d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q112a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q112a
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Сбор: iron ingot","color":"aqua","bold":true},{"text":"  —  ","color":"gray"},{"text":"Принеси 24 × iron ingot.","color":"white"}]
