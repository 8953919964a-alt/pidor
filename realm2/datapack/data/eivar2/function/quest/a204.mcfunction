execute unless score @s lvl matches 74.. run return run tellraw @s ["",{"text":"Нужен уровень 74.","color":"red"}]
execute if entity @s[tag=r2q204d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q204a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q204a
scoreboard players operation @s r2b204 = @s r2k_evok
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Затонувший сирена","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 18 существ вида «Затонувший сирена» (ур. 74).","color":"white"}]
