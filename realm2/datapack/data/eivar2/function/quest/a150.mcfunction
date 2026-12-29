execute unless score @s lvl matches 63.. run return run tellraw @s ["",{"text":"Нужен уровень 63.","color":"red"}]
execute if entity @s[tag=r2q150d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q150a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q150a
scoreboard players operation @s r2b150 = @s r2k_bree
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Ледяной снеговик","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 30 существ вида «Ледяной снеговик» (ур. 66).","color":"white"}]
