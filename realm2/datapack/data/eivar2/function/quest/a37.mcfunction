execute unless score @s lvl matches 38.. run return run tellraw @s ["",{"text":"Нужен уровень 38.","color":"red"}]
execute if entity @s[tag=r2q37d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q37a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q37a
scoreboard players operation @s r2b37 = @s r2k_husk
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Пепельный костогрыз","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 44 существ вида «Пепельный костогрыз» (ур. 32).","color":"white"}]
