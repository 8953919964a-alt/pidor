execute unless score @s lvl matches 88.. run return run tellraw @s ["",{"text":"Нужен уровень 88.","color":"red"}]
execute if entity @s[tag=r2q296d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q296a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q296a
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Разведка: Трон Эйвара","color":"green","bold":true},{"text":"  —  ","color":"gray"},{"text":"Дойди до места «Трон Эйвара» (радиус 40 блоков от метки).","color":"white"}]
