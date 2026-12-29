execute unless score @s lvl matches 56.. run return run tellraw @s ["",{"text":"Нужен уровень 56.","color":"red"}]
execute if entity @s[tag=r2q104d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q104a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q104a
scoreboard players operation @s r2b104 = @s r2k_spid
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Мшистый волк","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 58 существ вида «Мшистый волк» (ур. 56).","color":"white"}]
