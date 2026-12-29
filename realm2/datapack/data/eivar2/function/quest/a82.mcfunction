execute unless score @s lvl matches 45.. run return run tellraw @s ["",{"text":"Нужен уровень 45.","color":"red"}]
execute if entity @s[tag=r2q82d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q82a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q82a
scoreboard players operation @s r2b82 = @s r2k_pill
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Тенистый скиталец","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 14 существ вида «Тенистый скиталец» (ур. 54).","color":"white"}]
