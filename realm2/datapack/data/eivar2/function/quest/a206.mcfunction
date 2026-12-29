execute unless score @s lvl matches 75.. run return run tellraw @s ["",{"text":"Нужен уровень 75.","color":"red"}]
execute if entity @s[tag=r2q206d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q206a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q206a
scoreboard players operation @s r2b206 = @s r2k_guar
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Коралловый скелет","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 22 существ вида «Коралловый скелет» (ур. 81).","color":"white"}]
