execute unless score @s lvl matches 33.. run return run tellraw @s ["",{"text":"Нужен уровень 33.","color":"red"}]
execute if entity @s[tag=r2q26d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q26a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q26a
scoreboard players operation @s r2b26 = @s r2k_skel
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Выжженный шаман","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 22 существ вида «Выжженный шаман» (ур. 39).","color":"white"}]
