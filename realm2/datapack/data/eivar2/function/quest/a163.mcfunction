execute unless score @s lvl matches 69.. run return run tellraw @s ["",{"text":"Нужен уровень 69.","color":"red"}]
execute if entity @s[tag=r2q163d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q163a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q163a
scoreboard players operation @s r2b163 = @s r2k_stra
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Ледяной кристалл","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 56 существ вида «Ледяной кристалл» (ур. 66).","color":"white"}]
