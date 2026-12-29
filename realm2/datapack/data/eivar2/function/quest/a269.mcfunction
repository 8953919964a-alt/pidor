execute unless score @s lvl matches 90.. run return run tellraw @s ["",{"text":"Нужен уровень 90.","color":"red"}]
execute if entity @s[tag=r2q269d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q269a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q269a
scoreboard players operation @s r2b269 = @s r2k_ravag
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Бездонный лик","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 28 существ вида «Бездонный лик» (ур. 90).","color":"white"}]
