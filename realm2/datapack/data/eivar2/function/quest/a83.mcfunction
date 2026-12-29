execute unless score @s lvl matches 45.. run return run tellraw @s ["",{"text":"Нужен уровень 45.","color":"red"}]
execute if entity @s[tag=r2q83d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q83a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q83a
scoreboard players operation @s r2b83 = @s r2k_vind
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Мшистый леший","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 16 существ вида «Мшистый леший» (ур. 57).","color":"white"}]
