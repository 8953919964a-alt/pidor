execute unless score @s lvl matches 68.. run return run tellraw @s ["",{"text":"Нужен уровень 68.","color":"red"}]
execute if entity @s[tag=r2q161d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q161a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q161a
scoreboard players operation @s r2b161 = @s r2k_skel
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Кристальный звонник","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 52 существ вида «Кристальный звонник» (ур. 59).","color":"white"}]
