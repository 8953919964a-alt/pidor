execute unless score @s lvl matches 80.. run return run tellraw @s ["",{"text":"Нужен уровень 80.","color":"red"}]
execute if entity @s[tag=r2q232d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q232a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q232a
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Сбор: emerald","color":"aqua","bold":true},{"text":"  —  ","color":"gray"},{"text":"Принеси 24 × emerald.","color":"white"}]
