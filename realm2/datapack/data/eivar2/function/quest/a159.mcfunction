execute unless score @s lvl matches 67.. run return run tellraw @s ["",{"text":"Нужен уровень 67.","color":"red"}]
execute if entity @s[tag=r2q159d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q159a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q159a
scoreboard players operation @s r2b159 = @s r2k_vex
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Ледяной легионер","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 48 существ вида «Ледяной легионер» (ур. 67).","color":"white"}]
