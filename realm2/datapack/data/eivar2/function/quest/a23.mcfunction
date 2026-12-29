execute unless score @s lvl matches 31.. run return run tellraw @s ["",{"text":"Нужен уровень 31.","color":"red"}]
execute if entity @s[tag=r2q23d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q23a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q23a
scoreboard players operation @s r2b23 = @s r2k_cspi
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Тлеющий бродяга","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 16 существ вида «Тлеющий бродяга» (ур. 43).","color":"white"}]
