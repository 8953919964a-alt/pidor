execute unless score @s lvl matches 65.. run return run tellraw @s ["",{"text":"Нужен уровень 65.","color":"red"}]
execute if entity @s[tag=r2q154d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q154a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q154a
scoreboard players operation @s r2b154 = @s r2k_vind
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Ледяной элементаль","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 38 существ вида «Ледяной элементаль» (ур. 65).","color":"white"}]
