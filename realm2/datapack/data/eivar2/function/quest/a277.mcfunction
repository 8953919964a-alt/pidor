execute unless score @s lvl matches 94.. run return run tellraw @s ["",{"text":"Нужен уровень 94.","color":"red"}]
execute if entity @s[tag=r2q277d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q277a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q277a
scoreboard players operation @s r2b277 = @s r2k_wskel
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Бездонный осколок","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 44 существ вида «Бездонный осколок» (ур. 88).","color":"white"}]
