execute unless score @s lvl matches 91.. run return run tellraw @s ["",{"text":"Нужен уровень 91.","color":"red"}]
execute if entity @s[tag=r2q270d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q270a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q270a
scoreboard players operation @s r2b270 = @s r2k_evok
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Багровый уста","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 30 существ вида «Багровый уста» (ур. 94).","color":"white"}]
