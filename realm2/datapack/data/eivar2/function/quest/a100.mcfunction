execute unless score @s lvl matches 54.. run return run tellraw @s ["",{"text":"Нужен уровень 54.","color":"red"}]
execute if entity @s[tag=r2q100d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q100a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q100a
scoreboard players operation @s r2b100 = @s r2k_pill
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Мшистый стражник","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 50 существ вида «Мшистый стражник» (ур. 57).","color":"white"}]
