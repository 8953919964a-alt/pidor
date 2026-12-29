execute unless score @s lvl matches 38.. run return run tellraw @s ["",{"text":"Нужен уровень 38.","color":"red"}]
execute if entity @s[tag=r2q36d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q36a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q36a
scoreboard players operation @s r2b36 = @s r2k_bogg
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Тлеющий пёс","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 42 существ вида «Тлеющий пёс» (ур. 44).","color":"white"}]
