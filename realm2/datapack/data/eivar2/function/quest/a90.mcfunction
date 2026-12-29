execute unless score @s lvl matches 49.. run return run tellraw @s ["",{"text":"Нужен уровень 49.","color":"red"}]
execute if entity @s[tag=r2q90d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q90a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q90a
scoreboard players operation @s r2b90 = @s r2k_vex
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Тенистый ворон","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 30 существ вида «Тенистый ворон» (ур. 52).","color":"white"}]
