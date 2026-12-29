execute unless score @s lvl matches 53.. run return run tellraw @s ["",{"text":"Нужен уровень 53.","color":"red"}]
execute if entity @s[tag=r2q99d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q99a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q99a
scoreboard players operation @s r2b99 = @s r2k_witc
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Тенистый дровосек","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 48 существ вида «Тенистый дровосек» (ур. 53).","color":"white"}]
