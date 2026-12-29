execute unless score @s lvl matches 35.. run return run tellraw @s ["",{"text":"Нужен уровень 35.","color":"red"}]
execute if entity @s[tag=r2q31d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q31a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q31a
scoreboard players operation @s r2b31 = @s r2k_husk
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Тлеющий скиталец","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 32 существ вида «Тлеющий скиталец» (ур. 41).","color":"white"}]
