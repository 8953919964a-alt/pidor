execute unless score @s lvl matches 95.. run return run tellraw @s ["",{"text":"Нужен уровень 95.","color":"red"}]
execute if entity @s[tag=r2q278d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q278a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q278a
scoreboard players operation @s r2b278 = @s r2k_pbrute
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Багровый тиран","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 46 существ вида «Багровый тиран» (ур. 92).","color":"white"}]
