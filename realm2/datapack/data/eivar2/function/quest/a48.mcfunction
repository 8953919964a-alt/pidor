execute unless score @s lvl matches 44.. run return run tellraw @s ["",{"text":"Нужен уровень 44.","color":"red"}]
execute if entity @s[tag=r2q48d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q48a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q48a
scoreboard players operation @s r2b48 = @s r2k_bogg
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Выжженный трупоед","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 66 существ вида «Выжженный трупоед» (ур. 41).","color":"white"}]
