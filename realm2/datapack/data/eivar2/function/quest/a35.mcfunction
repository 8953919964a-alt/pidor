execute unless score @s lvl matches 37.. run return run tellraw @s ["",{"text":"Нужен уровень 37.","color":"red"}]
execute if entity @s[tag=r2q35d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q35a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q35a
scoreboard players operation @s r2b35 = @s r2k_cspi
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Выжженный сторож","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 40 существ вида «Выжженный сторож» (ур. 40).","color":"white"}]
