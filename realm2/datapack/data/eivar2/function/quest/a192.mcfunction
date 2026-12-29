execute unless score @s lvl matches 81.. run return run tellraw @s ["",{"text":"Нужен уровень 81.","color":"red"}]
execute if entity @s[tag=r2q192d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q192a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q192a
scoreboard players set @s r2seal 66
give @s minecraft:fire_charge[minecraft:custom_name={"text":"Печать: Коралловый Жрец Прилива","color":"red","italic":false},minecraft:max_stack_size=1,minecraft:custom_data={r2seal:1b}]
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Охота: Коралловый Жрец Прилива","color":"red","bold":true},{"text":"  —  ","color":"gray"},{"text":"Найди и убей Коралловый Жрец Прилива в арене региона «Затонувшие Чертоги».","color":"white"}]
