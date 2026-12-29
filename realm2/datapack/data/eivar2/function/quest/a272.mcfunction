execute unless score @s lvl matches 92.. run return run tellraw @s ["",{"text":"Нужен уровень 92.","color":"red"}]
execute if entity @s[tag=r2q272d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q272a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q272a
scoreboard players operation @s r2b272 = @s r2k_pbrute
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Бездонный тиран","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 34 существ вида «Бездонный тиран» (ур. 86).","color":"white"}]
