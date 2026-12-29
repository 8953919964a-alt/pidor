execute unless score @s lvl matches 81.. run return run tellraw @s ["",{"text":"Нужен уровень 81.","color":"red"}]
execute if entity @s[tag=r2q218d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q218a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q218a
scoreboard players operation @s r2b218 = @s r2k_guar
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Коралловый страж","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 46 существ вида «Коралловый страж» (ур. 78).","color":"white"}]
