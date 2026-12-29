execute unless score @s lvl matches 85.. run return run tellraw @s ["",{"text":"Нужен уровень 85.","color":"red"}]
execute if entity @s[tag=r2q227d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q227a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q227a
scoreboard players operation @s r2b227 = @s r2k_phan
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Коралловый моллюск","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 64 существ вида «Коралловый моллюск» (ур. 79).","color":"white"}]
