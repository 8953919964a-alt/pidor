execute unless score @s lvl matches 78.. run return run tellraw @s ["",{"text":"Нужен уровень 78.","color":"red"}]
execute if entity @s[tag=r2q212d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q212a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q212a
scoreboard players operation @s r2b212 = @s r2k_guar
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Затонувший страж","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 34 существ вида «Затонувший страж» (ур. 72).","color":"white"}]
