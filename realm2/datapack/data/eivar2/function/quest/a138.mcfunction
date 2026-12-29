execute unless score @s lvl matches 72.. run return run tellraw @s ["",{"text":"Нужен уровень 72.","color":"red"}]
execute if entity @s[tag=r2q138d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q138a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q138a
scoreboard players set @s r2seal 54
give @s minecraft:fire_charge[minecraft:custom_name={"text":"Печать: Кварцевый Хранитель Вершины","color":"red","italic":false},minecraft:max_stack_size=1,minecraft:custom_data={r2seal:1b}]
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Охота: Кварцевый Хранитель Вершины","color":"red","bold":true},{"text":"  —  ","color":"gray"},{"text":"Найди и убей Кварцевый Хранитель Вершины в арене региона «Кристальные Пики».","color":"white"}]
