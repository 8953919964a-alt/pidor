execute unless score @s lvl matches 37.. run return run tellraw @s ["",{"text":"Нужен уровень 37.","color":"red"}]
execute if entity @s[tag=r2q34d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q34a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q34a
scoreboard players operation @s r2b34 = @s r2k_spid
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Выжженный страж","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 38 существ вида «Выжженный страж» (ур. 37).","color":"white"}]
