execute unless score @s lvl matches 100.. run return run tellraw @s ["",{"text":"Нужен уровень 100.","color":"red"}]
execute if entity @s[tag=r2q288d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q288a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q288a
scoreboard players operation @s r2b288 = @s r2k_evok
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Багровый разлом","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 66 существ вида «Багровый разлом» (ур. 97).","color":"white"}]
