execute unless score @s lvl matches 63.. run return run tellraw @s ["",{"text":"Нужен уровень 63.","color":"red"}]
execute if entity @s[tag=r2q171d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q171a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q171a
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Сбор: amethyst shard","color":"aqua","bold":true},{"text":"  —  ","color":"gray"},{"text":"Принеси 20 × amethyst shard.","color":"white"}]
