execute unless score @s lvl matches 98.. run return run tellraw @s ["",{"text":"Нужен уровень 98.","color":"red"}]
execute if entity @s[tag=r2q285d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q285a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q285a
scoreboard players operation @s r2b285 = @s r2k_hoglin
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Бездонный жнец","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 60 существ вида «Бездонный жнец» (ур. 86).","color":"white"}]
