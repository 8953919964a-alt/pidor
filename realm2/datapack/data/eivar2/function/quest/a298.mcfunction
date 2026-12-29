execute unless score @s lvl matches 94.. run return run tellraw @s ["",{"text":"Нужен уровень 94.","color":"red"}]
execute if entity @s[tag=r2q298d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q298a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q298a
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Разведка: Звёздный Провал","color":"green","bold":true},{"text":"  —  ","color":"gray"},{"text":"Дойди до места «Звёздный Провал» (радиус 40 блоков от метки).","color":"white"}]
