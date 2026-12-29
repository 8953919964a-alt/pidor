execute unless score @s lvl matches 73.. run return run tellraw @s ["",{"text":"Нужен уровень 73.","color":"red"}]
execute if entity @s[tag=r2q203d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q203a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q203a
scoreboard players operation @s r2b203 = @s r2k_phan
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Глубинный моллюск","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 16 существ вида «Глубинный моллюск» (ур. 85).","color":"white"}]
