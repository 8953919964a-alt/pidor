execute unless score @s lvl matches 80.. run return run tellraw @s ["",{"text":"Нужен уровень 80.","color":"red"}]
execute if entity @s[tag=r2q238d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q238a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q238a
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Разведка: Приливная Башня","color":"green","bold":true},{"text":"  —  ","color":"gray"},{"text":"Дойди до места «Приливная Башня» (радиус 40 блоков от метки).","color":"white"}]
