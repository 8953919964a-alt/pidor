execute unless score @s lvl matches 43.. run return run tellraw @s ["",{"text":"Нужен уровень 43.","color":"red"}]
execute if entity @s[tag=r2q46d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q46a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q46a
scoreboard players operation @s r2b46 = @s r2k_spid
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Пепельный скелет","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 62 существ вида «Пепельный скелет» (ур. 34).","color":"white"}]
