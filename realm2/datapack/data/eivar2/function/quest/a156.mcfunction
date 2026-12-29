execute unless score @s lvl matches 66.. run return run tellraw @s ["",{"text":"Нужен уровень 66.","color":"red"}]
execute if entity @s[tag=r2q156d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q156a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q156a
scoreboard players operation @s r2b156 = @s r2k_bree
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Кварцевый снеговик","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 42 существ вида «Кварцевый снеговик» (ур. 72).","color":"white"}]
