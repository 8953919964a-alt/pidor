execute unless score @s lvl matches 41.. run return run tellraw @s ["",{"text":"Нужен уровень 41.","color":"red"}]
execute if entity @s[tag=r2q43d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q43a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q43a
scoreboard players operation @s r2b43 = @s r2k_husk
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Выжженный костогрыз","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 56 существ вида «Выжженный костогрыз» (ур. 38).","color":"white"}]
