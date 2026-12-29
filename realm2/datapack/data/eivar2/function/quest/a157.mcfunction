execute unless score @s lvl matches 66.. run return run tellraw @s ["",{"text":"Нужен уровень 66.","color":"red"}]
execute if entity @s[tag=r2q157d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q157a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q157a
scoreboard players operation @s r2b157 = @s r2k_stra
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Кристальный кристалл","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 44 существ вида «Кристальный кристалл» (ур. 60).","color":"white"}]
