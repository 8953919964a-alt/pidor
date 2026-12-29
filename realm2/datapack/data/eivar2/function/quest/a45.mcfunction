execute unless score @s lvl matches 42.. run return run tellraw @s ["",{"text":"Нужен уровень 42.","color":"red"}]
execute if entity @s[tag=r2q45d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q45a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q45a
scoreboard players operation @s r2b45 = @s r2k_zomb
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Пепельный падальщик","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 60 существ вида «Пепельный падальщик» (ур. 30).","color":"white"}]
