execute unless score @s lvl matches 46.. run return run tellraw @s ["",{"text":"Нужен уровень 46.","color":"red"}]
execute if entity @s[tag=r2q85d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q85a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q85a
scoreboard players operation @s r2b85 = @s r2k_skel
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Тенистый охотник","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 20 существ вида «Тенистый охотник» (ур. 49).","color":"white"}]
