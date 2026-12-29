execute unless score @s lvl matches 72.. run return run tellraw @s ["",{"text":"Нужен уровень 72.","color":"red"}]
execute if entity @s[tag=r2q180d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q180a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q180a
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Разведка: Гнездо Ветров","color":"green","bold":true},{"text":"  —  ","color":"gray"},{"text":"Дойди до места «Гнездо Ветров» (радиус 40 блоков от метки).","color":"white"}]
