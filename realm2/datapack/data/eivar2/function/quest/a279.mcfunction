execute unless score @s lvl matches 95.. run return run tellraw @s ["",{"text":"Нужен уровень 95.","color":"red"}]
execute if entity @s[tag=r2q279d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q279a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q279a
scoreboard players operation @s r2b279 = @s r2k_hoglin
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Багровый владыка","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 48 существ вида «Багровый владыка» (ур. 95).","color":"white"}]
