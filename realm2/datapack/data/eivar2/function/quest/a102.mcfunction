execute unless score @s lvl matches 55.. run return run tellraw @s ["",{"text":"Нужен уровень 55.","color":"red"}]
execute if entity @s[tag=r2q102d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q102a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q102a
scoreboard players operation @s r2b102 = @s r2k_vex
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Сумеречный ёж","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 54 существ вида «Сумеречный ёж» (ур. 49).","color":"white"}]
