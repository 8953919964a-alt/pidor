execute unless score @s lvl matches 93.. run return run tellraw @s ["",{"text":"Нужен уровень 93.","color":"red"}]
execute if entity @s[tag=r2q275d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q275a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q275a
scoreboard players operation @s r2b275 = @s r2k_ravag
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Багровый лик","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 40 существ вида «Багровый лик» (ур. 96).","color":"white"}]
