execute unless score @s lvl matches 71.. run return run tellraw @s ["",{"text":"Нужен уровень 71.","color":"red"}]
execute if entity @s[tag=r2q166d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q166a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q166a
scoreboard players operation @s r2b166 = @s r2k_vind
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Кристальный пик","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 62 существ вида «Кристальный пик» (ур. 62).","color":"white"}]
