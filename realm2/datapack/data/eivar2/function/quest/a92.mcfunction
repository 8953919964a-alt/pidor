execute unless score @s lvl matches 50.. run return run tellraw @s ["",{"text":"Нужен уровень 50.","color":"red"}]
execute if entity @s[tag=r2q92d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q92a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q92a
scoreboard players operation @s r2b92 = @s r2k_spid
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Сумеречный волк","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 34 существ вида «Сумеречный волк» (ур. 44).","color":"white"}]
