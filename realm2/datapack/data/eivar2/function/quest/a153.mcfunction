execute unless score @s lvl matches 64.. run return run tellraw @s ["",{"text":"Нужен уровень 64.","color":"red"}]
execute if entity @s[tag=r2q153d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q153a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q153a
scoreboard players operation @s r2b153 = @s r2k_vex
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Кристальный легионер","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 36 существ вида «Кристальный легионер» (ур. 61).","color":"white"}]
