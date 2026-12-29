execute unless score @s lvl matches 36.. run return run tellraw @s ["",{"text":"Нужен уровень 36.","color":"red"}]
execute if entity @s[tag=r2q33d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q33a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q33a
scoreboard players operation @s r2b33 = @s r2k_zomb
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Пепельный налётчик","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 36 существ вида «Пепельный налётчик» (ур. 33).","color":"white"}]
