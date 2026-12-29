execute unless score @s lvl matches 92.. run return run tellraw @s ["",{"text":"Нужен уровень 92.","color":"red"}]
execute if entity @s[tag=r2q273d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q273a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q273a
scoreboard players operation @s r2b273 = @s r2k_hoglin
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Бездонный владыка","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 36 существ вида «Бездонный владыка» (ур. 89).","color":"white"}]
