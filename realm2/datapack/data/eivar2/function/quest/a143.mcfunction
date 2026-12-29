execute unless score @s lvl matches 59.. run return run tellraw @s ["",{"text":"Нужен уровень 59.","color":"red"}]
execute if entity @s[tag=r2q143d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q143a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q143a
scoreboard players operation @s r2b143 = @s r2k_skel
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Кварцевый звонник","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 16 существ вида «Кварцевый звонник» (ур. 71).","color":"white"}]
