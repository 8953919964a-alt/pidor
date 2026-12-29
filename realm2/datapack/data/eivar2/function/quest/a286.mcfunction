execute unless score @s lvl matches 99.. run return run tellraw @s ["",{"text":"Нужен уровень 99.","color":"red"}]
execute if entity @s[tag=r2q286d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q286a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q286a
scoreboard players operation @s r2b286 = @s r2k_ender
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Бездонный прислужник","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 62 существ вида «Бездонный прислужник» (ур. 90).","color":"white"}]
