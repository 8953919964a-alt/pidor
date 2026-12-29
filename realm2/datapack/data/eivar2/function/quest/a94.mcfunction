execute unless score @s lvl matches 51.. run return run tellraw @s ["",{"text":"Нужен уровень 51.","color":"red"}]
execute if entity @s[tag=r2q94d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q94a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q94a
scoreboard players operation @s r2b94 = @s r2k_pill
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Тенистый стражник","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 38 существ вида «Тенистый стражник» (ур. 51).","color":"white"}]
