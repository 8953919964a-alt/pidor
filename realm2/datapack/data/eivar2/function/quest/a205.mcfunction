execute unless score @s lvl matches 74.. run return run tellraw @s ["",{"text":"Нужен уровень 74.","color":"red"}]
execute if entity @s[tag=r2q205d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q205a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q205a
scoreboard players operation @s r2b205 = @s r2k_drow
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Коралловый утопленник","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 20 существ вида «Коралловый утопленник» (ур. 77).","color":"white"}]
