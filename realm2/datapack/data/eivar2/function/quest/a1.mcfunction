execute unless score @s lvl matches 30.. run return run tellraw @s ["",{"text":"Нужен уровень 30.","color":"red"}]
execute if entity @s[tag=r2q1d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q1a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q1a
scoreboard players set @s r2seal 1
give @s minecraft:fire_charge[minecraft:custom_name={"text":"Печать: Хозяин Топи","color":"red","italic":false},minecraft:max_stack_size=1,minecraft:custom_data={r2seal:1b}]
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Охота: Хозяин Топи","color":"red","bold":true},{"text":"  —  ","color":"gray"},{"text":"Найди и убей Хозяин Топи в арене региона «Пепельные Пустоши».","color":"white"}]
