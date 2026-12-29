execute unless score @s lvl matches 52.. run return run tellraw @s ["",{"text":"Нужен уровень 52.","color":"red"}]
execute if entity @s[tag=r2q71d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q71a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q71a
scoreboard players set @s r2seal 29
give @s minecraft:fire_charge[minecraft:custom_name={"text":"Печать: Сумеречный Шёпот","color":"red","italic":false},minecraft:max_stack_size=1,minecraft:custom_data={r2seal:1b}]
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Охота: Сумеречный Шёпот","color":"red","bold":true},{"text":"  —  ","color":"gray"},{"text":"Найди и убей Сумеречный Шёпот в арене региона «Сумеречный Лес».","color":"white"}]
