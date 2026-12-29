execute unless score @s lvl matches 34.. run return run tellraw @s ["",{"text":"Нужен уровень 34.","color":"red"}]
execute if entity @s[tag=r2q28d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q28a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q28a
scoreboard players operation @s r2b28 = @s r2k_spid
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Пепельный страж","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 26 существ вида «Пепельный страж» (ур. 31).","color":"white"}]
