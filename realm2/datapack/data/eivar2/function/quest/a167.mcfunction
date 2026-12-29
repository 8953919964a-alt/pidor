execute unless score @s lvl matches 71.. run return run tellraw @s ["",{"text":"Нужен уровень 71.","color":"red"}]
execute if entity @s[tag=r2q167d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q167a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q167a
scoreboard players operation @s r2b167 = @s r2k_skel
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Ледяной звонник","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 64 существ вида «Ледяной звонник» (ур. 65).","color":"white"}]
