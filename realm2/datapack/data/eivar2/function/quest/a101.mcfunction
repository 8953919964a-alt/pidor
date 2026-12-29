execute unless score @s lvl matches 54.. run return run tellraw @s ["",{"text":"Нужен уровень 54.","color":"red"}]
execute if entity @s[tag=r2q101d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q101a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q101a
scoreboard players operation @s r2b101 = @s r2k_vind
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Сумеречный леший","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 52 существ вида «Сумеречный леший» (ур. 45).","color":"white"}]
