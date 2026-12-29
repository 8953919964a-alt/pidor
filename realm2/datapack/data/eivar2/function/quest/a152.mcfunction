execute unless score @s lvl matches 64.. run return run tellraw @s ["",{"text":"Нужен уровень 64.","color":"red"}]
execute if entity @s[tag=r2q152d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q152a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q152a
scoreboard players operation @s r2b152 = @s r2k_phan
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Кристальный призрак","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 34 существ вида «Кристальный призрак» (ур. 58).","color":"white"}]
