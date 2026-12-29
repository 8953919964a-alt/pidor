execute unless score @s lvl matches 67.. run return run tellraw @s ["",{"text":"Нужен уровень 67.","color":"red"}]
execute if entity @s[tag=r2q158d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q158a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q158a
scoreboard players operation @s r2b158 = @s r2k_phan
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Ледяной призрак","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 46 существ вида «Ледяной призрак» (ур. 64).","color":"white"}]
