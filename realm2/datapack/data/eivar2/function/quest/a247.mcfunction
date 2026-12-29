execute unless score @s lvl matches 90.. run return run tellraw @s ["",{"text":"Нужен уровень 90.","color":"red"}]
execute if entity @s[tag=r2q247d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q247a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q247a
scoreboard players set @s r2seal 79
give @s minecraft:fire_charge[minecraft:custom_name={"text":"Печать: Бездонный Немой Судья","color":"red","italic":false},minecraft:max_stack_size=1,minecraft:custom_data={r2seal:1b}]
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Охота: Бездонный Немой Судья","color":"red","bold":true},{"text":"  —  ","color":"gray"},{"text":"Найди и убей Бездонный Немой Судья в арене региона «Бездна Эйвара».","color":"white"}]
