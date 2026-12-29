execute unless score @s lvl matches 61.. run return run tellraw @s ["",{"text":"Нужен уровень 61.","color":"red"}]
execute if entity @s[tag=r2q147d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q147a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q147a
scoreboard players operation @s r2b147 = @s r2k_vex
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Кварцевый стрелок","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 24 существ вида «Кварцевый стрелок» (ур. 70).","color":"white"}]
