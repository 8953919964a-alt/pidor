execute unless score @s lvl matches 70.. run return run tellraw @s ["",{"text":"Нужен уровень 70.","color":"red"}]
execute if entity @s[tag=r2q165d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q165a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q165a
scoreboard players operation @s r2b165 = @s r2k_vex
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Кристальный стрелок","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 60 существ вида «Кристальный стрелок» (ур. 58).","color":"white"}]
