execute unless score @s lvl matches 90.. run return run tellraw @s ["",{"text":"Нужен уровень 90.","color":"red"}]
execute if entity @s[tag=r2q268d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q268a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q268a
scoreboard players operation @s r2b268 = @s r2k_ender
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Бездонный глашатай","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 26 существ вида «Бездонный глашатай» (ур. 87).","color":"white"}]
