execute unless score @s lvl matches 96.. run return run tellraw @s ["",{"text":"Нужен уровень 96.","color":"red"}]
execute if entity @s[tag=r2q281d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q281a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q281a
scoreboard players operation @s r2b281 = @s r2k_ravag
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Бездонный страж бездны","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 52 существ вида «Бездонный страж бездны» (ур. 87).","color":"white"}]
