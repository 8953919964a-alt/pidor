execute unless score @s lvl matches 39.. run return run tellraw @s ["",{"text":"Нужен уровень 39.","color":"red"}]
execute if entity @s[tag=r2q38d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q38a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q38a
scoreboard players operation @s r2b38 = @s r2k_skel
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Выжженный грызун","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 46 существ вида «Выжженный грызун» (ур. 36).","color":"white"}]
