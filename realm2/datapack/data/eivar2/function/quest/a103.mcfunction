execute unless score @s lvl matches 55.. run return run tellraw @s ["",{"text":"Нужен уровень 55.","color":"red"}]
execute if entity @s[tag=r2q103d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q103a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q103a
scoreboard players operation @s r2b103 = @s r2k_skel
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Тенистый грибник","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 56 существ вида «Тенистый грибник» (ур. 52).","color":"white"}]
