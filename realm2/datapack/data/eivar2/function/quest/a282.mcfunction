execute unless score @s lvl matches 97.. run return run tellraw @s ["",{"text":"Нужен уровень 97.","color":"red"}]
execute if entity @s[tag=r2q282d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q282a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q282a
scoreboard players operation @s r2b282 = @s r2k_evok
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Бездонный разлом","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 54 существ вида «Бездонный разлом» (ур. 91).","color":"white"}]
