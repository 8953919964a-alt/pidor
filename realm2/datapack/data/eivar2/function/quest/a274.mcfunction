execute unless score @s lvl matches 93.. run return run tellraw @s ["",{"text":"Нужен уровень 93.","color":"red"}]
execute if entity @s[tag=r2q274d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q274a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q274a
scoreboard players operation @s r2b274 = @s r2k_ender
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Багровый глашатай","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 38 существ вида «Багровый глашатай» (ур. 93).","color":"white"}]
