execute unless score @s lvl matches 97.. run return run tellraw @s ["",{"text":"Нужен уровень 97.","color":"red"}]
execute if entity @s[tag=r2q283d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q283a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q283a
scoreboard players operation @s r2b283 = @s r2k_wskel
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Багровый осколок","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 56 существ вида «Багровый осколок» (ур. 94).","color":"white"}]
