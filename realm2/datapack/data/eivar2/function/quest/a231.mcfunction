execute unless score @s lvl matches 77.. run return run tellraw @s ["",{"text":"Нужен уровень 77.","color":"red"}]
execute if entity @s[tag=r2q231d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q231a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q231a
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Сбор: ink sac","color":"aqua","bold":true},{"text":"  —  ","color":"gray"},{"text":"Принеси 20 × ink sac.","color":"white"}]
