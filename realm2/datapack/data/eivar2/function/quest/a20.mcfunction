execute unless score @s lvl matches 30.. run return run tellraw @s ["",{"text":"Нужен уровень 30.","color":"red"}]
execute if entity @s[tag=r2q20d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q20a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q20a
scoreboard players operation @s r2b20 = @s r2k_skel
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Пепельный шаман","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 10 существ вида «Пепельный шаман» (ур. 33).","color":"white"}]
