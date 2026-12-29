execute unless score @s lvl matches 52.. run return run tellraw @s ["",{"text":"Нужен уровень 52.","color":"red"}]
execute if entity @s[tag=r2q97d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q97a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q97a
scoreboard players operation @s r2b97 = @s r2k_skel
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Сумеречный грибник","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 44 существ вида «Сумеречный грибник» (ур. 46).","color":"white"}]
