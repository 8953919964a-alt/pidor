execute unless score @s lvl matches 52.. run return run tellraw @s ["",{"text":"Нужен уровень 52.","color":"red"}]
execute if entity @s[tag=r2q96d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q96a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q96a
scoreboard players operation @s r2b96 = @s r2k_vex
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Мшистый ворон","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 42 существ вида «Мшистый ворон» (ур. 58).","color":"white"}]
