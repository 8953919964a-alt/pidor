execute unless score @s lvl matches 56.. run return run tellraw @s ["",{"text":"Нужен уровень 56.","color":"red"}]
execute if entity @s[tag=r2q105d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q105a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q105a
scoreboard players operation @s r2b105 = @s r2k_witc
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Сумеречный дух","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 60 существ вида «Сумеречный дух» (ур. 44).","color":"white"}]
