execute unless score @s lvl matches 87.. run return run tellraw @s ["",{"text":"Нужен уровень 87.","color":"red"}]
execute if entity @s[tag=r2q263d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q263a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q263a
scoreboard players operation @s r2b263 = @s r2k_ravag
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Пустотный страж бездны","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 16 существ вида «Пустотный страж бездны» (ур. 99).","color":"white"}]
