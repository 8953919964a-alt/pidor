execute unless score @s lvl matches 96.. run return run tellraw @s ["",{"text":"Нужен уровень 96.","color":"red"}]
execute if entity @s[tag=r2q280d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q280a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q280a
scoreboard players operation @s r2b280 = @s r2k_ender
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Пустотный глашатай","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 50 существ вида «Пустотный глашатай» (ур. 99).","color":"white"}]
