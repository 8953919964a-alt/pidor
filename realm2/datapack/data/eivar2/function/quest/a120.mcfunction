execute unless score @s lvl matches 58.. run return run tellraw @s ["",{"text":"Нужен уровень 58.","color":"red"}]
execute if entity @s[tag=r2q120d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q120a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q120a
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Разведка: Смоляная Яма","color":"green","bold":true},{"text":"  —  ","color":"gray"},{"text":"Дойди до места «Смоляная Яма» (радиус 40 блоков от метки).","color":"white"}]
