execute unless score @s lvl matches 58.. run return run tellraw @s ["",{"text":"Нужен уровень 58.","color":"red"}]
execute if entity @s[tag=r2q175d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q175a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q175a
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Разведка: Стеклянный Перевал","color":"green","bold":true},{"text":"  —  ","color":"gray"},{"text":"Дойди до места «Стеклянный Перевал» (радиус 40 блоков от метки).","color":"white"}]
