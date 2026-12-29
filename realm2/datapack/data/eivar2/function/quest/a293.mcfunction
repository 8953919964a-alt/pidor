execute unless score @s lvl matches 97.. run return run tellraw @s ["",{"text":"Нужен уровень 97.","color":"red"}]
execute if entity @s[tag=r2q293d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q293a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q293a
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Сбор: ancient debris","color":"aqua","bold":true},{"text":"  —  ","color":"gray"},{"text":"Принеси 28 × ancient debris.","color":"white"}]
