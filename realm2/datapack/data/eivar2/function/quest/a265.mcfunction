execute unless score @s lvl matches 88.. run return run tellraw @s ["",{"text":"Нужен уровень 88.","color":"red"}]
execute if entity @s[tag=r2q265d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q265a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q265a
scoreboard players operation @s r2b265 = @s r2k_wskel
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Багровый вестник","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 20 существ вида «Багровый вестник» (ур. 91).","color":"white"}]
