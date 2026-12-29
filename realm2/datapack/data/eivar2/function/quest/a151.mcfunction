execute unless score @s lvl matches 63.. run return run tellraw @s ["",{"text":"Нужен уровень 63.","color":"red"}]
execute if entity @s[tag=r2q151d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q151a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q151a
scoreboard players operation @s r2b151 = @s r2k_stra
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Кварцевый страж","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 32 существ вида «Кварцевый страж» (ур. 69).","color":"white"}]
