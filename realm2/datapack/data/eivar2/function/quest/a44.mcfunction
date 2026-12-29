execute unless score @s lvl matches 42.. run return run tellraw @s ["",{"text":"Нужен уровень 42.","color":"red"}]
execute if entity @s[tag=r2q44d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q44a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q44a
scoreboard players operation @s r2b44 = @s r2k_skel
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Тлеющий грызун","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 58 существ вида «Тлеющий грызун» (ур. 42).","color":"white"}]
