execute unless score @s lvl matches 99.. run return run tellraw @s ["",{"text":"Нужен уровень 99.","color":"red"}]
execute if entity @s[tag=r2q287d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q287a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q287a
scoreboard players operation @s r2b287 = @s r2k_ravag
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Багровый страж бездны","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 64 существ вида «Багровый страж бездны» (ур. 93).","color":"white"}]
