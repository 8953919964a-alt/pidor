execute unless score @s lvl matches 84.. run return run tellraw @s ["",{"text":"Нужен уровень 84.","color":"red"}]
execute if entity @s[tag=r2q225d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q225a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q225a
scoreboard players operation @s r2b225 = @s r2k_witc
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Затонувший жрец","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 60 существ вида «Затонувший жрец» (ур. 72).","color":"white"}]
