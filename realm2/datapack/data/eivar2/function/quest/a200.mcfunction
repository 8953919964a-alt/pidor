execute unless score @s lvl matches 72.. run return run tellraw @s ["",{"text":"Нужен уровень 72.","color":"red"}]
execute if entity @s[tag=r2q200d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q200a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q200a
scoreboard players operation @s r2b200 = @s r2k_guar
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Затонувший скелет","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 10 существ вида «Затонувший скелет» (ур. 75).","color":"white"}]
