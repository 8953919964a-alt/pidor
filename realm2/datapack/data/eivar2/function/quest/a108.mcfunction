execute unless score @s lvl matches 58.. run return run tellraw @s ["",{"text":"Нужен уровень 58.","color":"red"}]
execute if entity @s[tag=r2q108d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q108a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q108a
scoreboard players operation @s r2b108 = @s r2k_vex
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Тенистый ёж","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 66 существ вида «Тенистый ёж» (ур. 55).","color":"white"}]
