execute unless score @s lvl matches 88.. run return run tellraw @s ["",{"text":"Нужен уровень 88.","color":"red"}]
execute if entity @s[tag=r2q264d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q264a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q264a
scoreboard players operation @s r2b264 = @s r2k_evok
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Бездонный уста","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 18 существ вида «Бездонный уста» (ур. 88).","color":"white"}]
