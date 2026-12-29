execute unless score @s lvl matches 39.. run return run tellraw @s ["",{"text":"Нужен уровень 39.","color":"red"}]
execute if entity @s[tag=r2q39d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q39a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q39a
scoreboard players operation @s r2b39 = @s r2k_zomb
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Выжженный налётчик","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 48 существ вида «Выжженный налётчик» (ур. 39).","color":"white"}]
