execute unless score @s lvl matches 62.. run return run tellraw @s ["",{"text":"Нужен уровень 62.","color":"red"}]
execute if entity @s[tag=r2q148d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q148a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q148a
scoreboard players operation @s r2b148 = @s r2k_vind
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Кристальный элементаль","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 26 существ вида «Кристальный элементаль» (ур. 59).","color":"white"}]
