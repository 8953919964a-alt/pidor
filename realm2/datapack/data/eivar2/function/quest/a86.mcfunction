execute unless score @s lvl matches 47.. run return run tellraw @s ["",{"text":"Нужен уровень 47.","color":"red"}]
execute if entity @s[tag=r2q86d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q86a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q86a
scoreboard players operation @s r2b86 = @s r2k_spid
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Тенистый паук","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 22 существ вида «Тенистый паук» (ур. 53).","color":"white"}]
