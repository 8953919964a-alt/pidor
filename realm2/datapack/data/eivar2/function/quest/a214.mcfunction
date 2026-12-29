execute unless score @s lvl matches 79.. run return run tellraw @s ["",{"text":"Нужен уровень 79.","color":"red"}]
execute if entity @s[tag=r2q214d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q214a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q214a
scoreboard players operation @s r2b214 = @s r2k_wskel
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Коралловый ныряльщик","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 38 существ вида «Коралловый ныряльщик» (ур. 79).","color":"white"}]
