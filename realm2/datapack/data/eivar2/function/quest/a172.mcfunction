execute unless score @s lvl matches 66.. run return run tellraw @s ["",{"text":"Нужен уровень 66.","color":"red"}]
execute if entity @s[tag=r2q172d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q172a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q172a
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Сбор: quartz","color":"aqua","bold":true},{"text":"  —  ","color":"gray"},{"text":"Принеси 24 × quartz.","color":"white"}]
