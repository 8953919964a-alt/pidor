execute unless score @s lvl matches 43.. run return run tellraw @s ["",{"text":"Нужен уровень 43.","color":"red"}]
execute if entity @s[tag=r2q47d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q47a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q47a
scoreboard players operation @s r2b47 = @s r2k_cspi
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Выжженный бродяга","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 64 существ вида «Выжженный бродяга» (ур. 37).","color":"white"}]
