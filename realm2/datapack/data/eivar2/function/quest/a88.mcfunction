execute unless score @s lvl matches 48.. run return run tellraw @s ["",{"text":"Нужен уровень 48.","color":"red"}]
execute if entity @s[tag=r2q88d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q88a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q88a
scoreboard players operation @s r2b88 = @s r2k_pill
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Сумеречный стражник","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 26 существ вида «Сумеречный стражник» (ур. 45).","color":"white"}]
