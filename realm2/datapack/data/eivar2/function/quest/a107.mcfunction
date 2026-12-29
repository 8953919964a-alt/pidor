execute unless score @s lvl matches 57.. run return run tellraw @s ["",{"text":"Нужен уровень 57.","color":"red"}]
execute if entity @s[tag=r2q107d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q107a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q107a
scoreboard players operation @s r2b107 = @s r2k_vind
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Тенистый леший","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 64 существ вида «Тенистый леший» (ур. 51).","color":"white"}]
