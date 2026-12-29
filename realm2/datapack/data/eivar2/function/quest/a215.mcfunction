execute unless score @s lvl matches 79.. run return run tellraw @s ["",{"text":"Нужен уровень 79.","color":"red"}]
execute if entity @s[tag=r2q215d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q215a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q215a
scoreboard players operation @s r2b215 = @s r2k_phan
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Коралловый утопленница","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 40 существ вида «Коралловый утопленница» (ур. 82).","color":"white"}]
