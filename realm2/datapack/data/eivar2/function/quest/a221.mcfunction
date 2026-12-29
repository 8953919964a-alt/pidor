execute unless score @s lvl matches 82.. run return run tellraw @s ["",{"text":"Нужен уровень 82.","color":"red"}]
execute if entity @s[tag=r2q221d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q221a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q221a
scoreboard players operation @s r2b221 = @s r2k_phan
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Затонувший моллюск","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 52 существ вида «Затонувший моллюск» (ур. 73).","color":"white"}]
