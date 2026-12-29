execute unless score @s lvl matches 36.. run return run tellraw @s ["",{"text":"Нужен уровень 36.","color":"red"}]
execute if entity @s[tag=r2q32d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q32a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q32a
scoreboard players operation @s r2b32 = @s r2k_skel
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Пепельный грызун","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 34 существ вида «Пепельный грызун» (ур. 30).","color":"white"}]
