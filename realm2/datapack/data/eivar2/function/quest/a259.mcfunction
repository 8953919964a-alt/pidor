execute unless score @s lvl matches 86.. run return run tellraw @s ["",{"text":"Нужен уровень 86.","color":"red"}]
execute if entity @s[tag=r2q259d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q259a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q259a
scoreboard players operation @s r2b259 = @s r2k_wskel
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Бездонный вестник","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 8 существ вида «Бездонный вестник» (ур. 86).","color":"white"}]
