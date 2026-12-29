execute unless score @s lvl matches 35.. run return run tellraw @s ["",{"text":"Нужен уровень 35.","color":"red"}]
execute if entity @s[tag=r2q51d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q51a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q51a
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Сбор: rotten flesh","color":"aqua","bold":true},{"text":"  —  ","color":"gray"},{"text":"Принеси 20 × rotten flesh.","color":"white"}]
