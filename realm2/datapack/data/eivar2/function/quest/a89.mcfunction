execute unless score @s lvl matches 48.. run return run tellraw @s ["",{"text":"Нужен уровень 48.","color":"red"}]
execute if entity @s[tag=r2q89d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q89a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q89a
scoreboard players operation @s r2b89 = @s r2k_vind
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Сумеречный тенек","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 28 существ вида «Сумеречный тенек» (ур. 48).","color":"white"}]
