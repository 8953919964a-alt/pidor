execute unless score @s lvl matches 72.. run return run tellraw @s ["",{"text":"Нужен уровень 72.","color":"red"}]
execute if entity @s[tag=r2q174d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q174a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q174a
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Сбор: lapis lazuli","color":"aqua","bold":true},{"text":"  —  ","color":"gray"},{"text":"Принеси 32 × lapis lazuli.","color":"white"}]
