execute unless score @s lvl matches 83.. run return run tellraw @s ["",{"text":"Нужен уровень 83.","color":"red"}]
execute if entity @s[tag=r2q222d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q222a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q222a
scoreboard players operation @s r2b222 = @s r2k_evok
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Затонувший щупальце","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 54 существ вида «Затонувший щупальце» (ур. 77).","color":"white"}]
