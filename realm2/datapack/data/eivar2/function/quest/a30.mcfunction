execute unless score @s lvl matches 35.. run return run tellraw @s ["",{"text":"Нужен уровень 35.","color":"red"}]
execute if entity @s[tag=r2q30d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q30a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q30a
scoreboard players operation @s r2b30 = @s r2k_bogg
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Выжженный пёс","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 30 существ вида «Выжженный пёс» (ур. 38).","color":"white"}]
