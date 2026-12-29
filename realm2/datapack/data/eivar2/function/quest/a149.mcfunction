execute unless score @s lvl matches 62.. run return run tellraw @s ["",{"text":"Нужен уровень 62.","color":"red"}]
execute if entity @s[tag=r2q149d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q149a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q149a
scoreboard players operation @s r2b149 = @s r2k_skel
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Кристальный инквизитор","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 28 существ вида «Кристальный инквизитор» (ур. 62).","color":"white"}]
