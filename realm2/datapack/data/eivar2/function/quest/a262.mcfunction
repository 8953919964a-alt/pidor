execute unless score @s lvl matches 87.. run return run tellraw @s ["",{"text":"Нужен уровень 87.","color":"red"}]
execute if entity @s[tag=r2q262d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q262a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q262a
scoreboard players operation @s r2b262 = @s r2k_ender
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Багровый прислужник","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 14 существ вида «Багровый прислужник» (ур. 96).","color":"white"}]
