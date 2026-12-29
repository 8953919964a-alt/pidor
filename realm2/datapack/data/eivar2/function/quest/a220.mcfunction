execute unless score @s lvl matches 82.. run return run tellraw @s ["",{"text":"Нужен уровень 82.","color":"red"}]
execute if entity @s[tag=r2q220d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q220a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q220a
scoreboard players operation @s r2b220 = @s r2k_wskel
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Глубинный ныряльщик","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 50 существ вида «Глубинный ныряльщик» (ур. 85).","color":"white"}]
