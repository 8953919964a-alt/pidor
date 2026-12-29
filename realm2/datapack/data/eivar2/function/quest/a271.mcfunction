execute unless score @s lvl matches 91.. run return run tellraw @s ["",{"text":"Нужен уровень 91.","color":"red"}]
execute if entity @s[tag=r2q271d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q271a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q271a
scoreboard players operation @s r2b271 = @s r2k_wskel
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Пустотный вестник","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 32 существ вида «Пустотный вестник» (ур. 97).","color":"white"}]
