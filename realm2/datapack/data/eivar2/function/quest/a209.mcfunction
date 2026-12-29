execute unless score @s lvl matches 76.. run return run tellraw @s ["",{"text":"Нужен уровень 76.","color":"red"}]
execute if entity @s[tag=r2q209d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q209a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q209a
scoreboard players operation @s r2b209 = @s r2k_phan
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Затонувший утопленница","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 28 существ вида «Затонувший утопленница» (ур. 76).","color":"white"}]
