execute unless score @s lvl matches 68.. run return run tellraw @s ["",{"text":"Нужен уровень 68.","color":"red"}]
execute if entity @s[tag=r2q160d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q160a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q160a
scoreboard players operation @s r2b160 = @s r2k_vind
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Кварцевый элементаль","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 50 существ вида «Кварцевый элементаль» (ур. 71).","color":"white"}]
