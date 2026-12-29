execute unless score @s lvl matches 49.. run return run tellraw @s ["",{"text":"Нужен уровень 49.","color":"red"}]
execute if entity @s[tag=r2q91d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q91a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q91a
scoreboard players operation @s r2b91 = @s r2k_skel
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Мшистый охотник","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 32 существ вида «Мшистый охотник» (ур. 55).","color":"white"}]
