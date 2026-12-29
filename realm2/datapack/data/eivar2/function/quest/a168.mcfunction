execute unless score @s lvl matches 72.. run return run tellraw @s ["",{"text":"Нужен уровень 72.","color":"red"}]
execute if entity @s[tag=r2q168d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q168a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q168a
scoreboard players operation @s r2b168 = @s r2k_bree
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Ледяной вихрь","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 66 существ вида «Ледяной вихрь» (ур. 69).","color":"white"}]
