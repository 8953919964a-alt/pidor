execute unless score @s lvl matches 77.. run return run tellraw @s ["",{"text":"Нужен уровень 77.","color":"red"}]
execute if entity @s[tag=r2q210d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q210a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q210a
scoreboard players operation @s r2b210 = @s r2k_evok
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Коралловый сирена","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 30 существ вида «Коралловый сирена» (ур. 80).","color":"white"}]
