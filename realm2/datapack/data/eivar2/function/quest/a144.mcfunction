execute unless score @s lvl matches 60.. run return run tellraw @s ["",{"text":"Нужен уровень 60.","color":"red"}]
execute if entity @s[tag=r2q144d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q144a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q144a
scoreboard players operation @s r2b144 = @s r2k_bree
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Кристальный снеговик","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 18 существ вида «Кристальный снеговик» (ур. 60).","color":"white"}]
