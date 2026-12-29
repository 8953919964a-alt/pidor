execute unless score @s lvl matches 94.. run return run tellraw @s ["",{"text":"Нужен уровень 94.","color":"red"}]
execute if entity @s[tag=r2q276d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q276a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q276a
scoreboard players operation @s r2b276 = @s r2k_evok
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Пустотный уста","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 42 существ вида «Пустотный уста» (ур. 100).","color":"white"}]
