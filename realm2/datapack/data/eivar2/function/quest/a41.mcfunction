execute unless score @s lvl matches 40.. run return run tellraw @s ["",{"text":"Нужен уровень 40.","color":"red"}]
execute if entity @s[tag=r2q41d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q41a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q41a
scoreboard players operation @s r2b41 = @s r2k_cspi
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Пепельный бродяга","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 52 существ вида «Пепельный бродяга» (ур. 31).","color":"white"}]
