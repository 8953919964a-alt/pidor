execute unless score @s lvl matches 40.. run return run tellraw @s ["",{"text":"Нужен уровень 40.","color":"red"}]
execute if entity @s[tag=r2q40d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q40a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q40a
scoreboard players operation @s r2b40 = @s r2k_spid
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Тлеющий страж","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 50 существ вида «Тлеющий страж» (ур. 43).","color":"white"}]
