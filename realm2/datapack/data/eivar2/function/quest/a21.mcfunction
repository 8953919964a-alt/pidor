execute unless score @s lvl matches 30.. run return run tellraw @s ["",{"text":"Нужен уровень 30.","color":"red"}]
execute if entity @s[tag=r2q21d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q21a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q21a
scoreboard players operation @s r2b21 = @s r2k_zomb
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Выжженный падальщик","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 12 существ вида «Выжженный падальщик» (ур. 36).","color":"white"}]
