execute unless score @s lvl matches 91.. run return run tellraw @s ["",{"text":"Нужен уровень 91.","color":"red"}]
execute if entity @s[tag=r2q248d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q248a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q248a
scoreboard players set @s r2seal 80
give @s minecraft:fire_charge[minecraft:custom_name={"text":"Печать: Бездонный Эхо Эйвара","color":"red","italic":false},minecraft:max_stack_size=1,minecraft:custom_data={r2seal:1b}]
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Охота: Бездонный Эхо Эйвара","color":"red","bold":true},{"text":"  —  ","color":"gray"},{"text":"Найди и убей Бездонный Эхо Эйвара в арене региона «Бездна Эйвара».","color":"white"}]
