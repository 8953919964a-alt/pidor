execute unless score @s lvl matches 41.. run return run tellraw @s ["",{"text":"Нужен уровень 41.","color":"red"}]
execute if entity @s[tag=r2q42d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q42a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q42a
scoreboard players operation @s r2b42 = @s r2k_bogg
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Пепельный трупоед","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 54 существ вида «Пепельный трупоед» (ур. 35).","color":"white"}]
