execute unless score @s lvl matches 73.. run return run tellraw @s ["",{"text":"Нужен уровень 73.","color":"red"}]
execute if entity @s[tag=r2q202d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q202a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q202a
scoreboard players operation @s r2b202 = @s r2k_wskel
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Коралловый прилив","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 14 существ вида «Коралловый прилив» (ур. 82).","color":"white"}]
