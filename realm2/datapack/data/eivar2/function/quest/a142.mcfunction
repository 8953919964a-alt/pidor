execute unless score @s lvl matches 59.. run return run tellraw @s ["",{"text":"Нужен уровень 59.","color":"red"}]
execute if entity @s[tag=r2q142d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q142a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q142a
scoreboard players operation @s r2b142 = @s r2k_vind
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Ледяной пик","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 14 существ вида «Ледяной пик» (ур. 68).","color":"white"}]
