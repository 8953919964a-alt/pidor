execute unless score @s lvl matches 33.. run return run tellraw @s ["",{"text":"Нужен уровень 33.","color":"red"}]
execute if entity @s[tag=r2q27d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q27a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q27a
scoreboard players operation @s r2b27 = @s r2k_zomb
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Тлеющий падальщик","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 24 существ вида «Тлеющий падальщик» (ур. 42).","color":"white"}]
