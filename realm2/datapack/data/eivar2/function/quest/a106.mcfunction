execute unless score @s lvl matches 57.. run return run tellraw @s ["",{"text":"Нужен уровень 57.","color":"red"}]
execute if entity @s[tag=r2q106d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q106a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q106a
scoreboard players operation @s r2b106 = @s r2k_pill
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Сумеречный скиталец","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 62 существ вида «Сумеречный скиталец» (ур. 48).","color":"white"}]
