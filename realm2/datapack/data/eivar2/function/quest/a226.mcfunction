execute unless score @s lvl matches 85.. run return run tellraw @s ["",{"text":"Нужен уровень 85.","color":"red"}]
execute if entity @s[tag=r2q226d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q226a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q226a
scoreboard players operation @s r2b226 = @s r2k_wskel
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Затонувший прилив","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 62 существ вида «Затонувший прилив» (ур. 76).","color":"white"}]
