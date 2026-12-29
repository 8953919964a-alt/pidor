execute unless score @s lvl matches 75.. run return run tellraw @s ["",{"text":"Нужен уровень 75.","color":"red"}]
execute if entity @s[tag=r2q207d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q207a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q207a
scoreboard players operation @s r2b207 = @s r2k_witc
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Глубинный жрец","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 24 существ вида «Глубинный жрец» (ур. 84).","color":"white"}]
