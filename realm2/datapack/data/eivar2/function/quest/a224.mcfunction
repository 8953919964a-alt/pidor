execute unless score @s lvl matches 84.. run return run tellraw @s ["",{"text":"Нужен уровень 84.","color":"red"}]
execute if entity @s[tag=r2q224d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q224a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q224a
scoreboard players operation @s r2b224 = @s r2k_guar
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Глубинный страж","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 58 существ вида «Глубинный страж» (ур. 84).","color":"white"}]
