execute unless score @s lvl matches 36.. run return run tellraw @s ["",{"text":"Нужен уровень 36.","color":"red"}]
execute if entity @s[tag=r2q9d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q9a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q9a
scoreboard players set @s r2seal 9
give @s minecraft:fire_charge[minecraft:custom_name={"text":"Печать: Пепельный Дозорный","color":"red","italic":false},minecraft:max_stack_size=1,minecraft:custom_data={r2seal:1b}]
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Охота: Пепельный Дозорный","color":"red","bold":true},{"text":"  —  ","color":"gray"},{"text":"Найди и убей Пепельный Дозорный в арене региона «Пепельные Пустоши».","color":"white"}]
