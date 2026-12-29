execute unless score @s lvl matches 32.. run return run tellraw @s ["",{"text":"Нужен уровень 32.","color":"red"}]
execute if entity @s[tag=r2q25d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q25a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q25a
scoreboard players operation @s r2b25 = @s r2k_husk
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Выжженный скиталец","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 20 существ вида «Выжженный скиталец» (ур. 35).","color":"white"}]
