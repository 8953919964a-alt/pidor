execute unless score @s lvl matches 53.. run return run tellraw @s ["",{"text":"Нужен уровень 53.","color":"red"}]
execute if entity @s[tag=r2q72d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q72a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q72a
scoreboard players set @s r2seal 30
give @s minecraft:fire_charge[minecraft:custom_name={"text":"Печать: Мшистый Владыка Чащи","color":"red","italic":false},minecraft:max_stack_size=1,minecraft:custom_data={r2seal:1b}]
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Охота: Мшистый Владыка Чащи","color":"red","bold":true},{"text":"  —  ","color":"gray"},{"text":"Найди и убей Мшистый Владыка Чащи в арене региона «Сумеречный Лес».","color":"white"}]
