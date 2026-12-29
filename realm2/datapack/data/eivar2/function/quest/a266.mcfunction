execute unless score @s lvl matches 89.. run return run tellraw @s ["",{"text":"Нужен уровень 89.","color":"red"}]
execute if entity @s[tag=r2q266d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q266a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q266a
scoreboard players operation @s r2b266 = @s r2k_pbrute
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Багровый эхо","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 22 существ вида «Багровый эхо» (ур. 95).","color":"white"}]
