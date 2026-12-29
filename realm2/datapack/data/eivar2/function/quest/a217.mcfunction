execute unless score @s lvl matches 80.. run return run tellraw @s ["",{"text":"Нужен уровень 80.","color":"red"}]
execute if entity @s[tag=r2q217d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q217a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q217a
scoreboard players operation @s r2b217 = @s r2k_drow
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Затонувший левиафан","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 44 существ вида «Затонувший левиафан» (ур. 74).","color":"white"}]
