execute unless score @s lvl matches 51.. run return run tellraw @s ["",{"text":"Нужен уровень 51.","color":"red"}]
execute if entity @s[tag=r2q95d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q95a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q95a
scoreboard players operation @s r2b95 = @s r2k_vind
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Тенистый тенек","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 40 существ вида «Тенистый тенек» (ур. 54).","color":"white"}]
