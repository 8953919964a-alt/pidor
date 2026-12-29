execute unless score @s lvl matches 44.. run return run tellraw @s ["",{"text":"Нужен уровень 44.","color":"red"}]
execute if entity @s[tag=r2q54d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q54a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q54a
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Сбор: wheat","color":"aqua","bold":true},{"text":"  —  ","color":"gray"},{"text":"Принеси 32 × wheat.","color":"white"}]
