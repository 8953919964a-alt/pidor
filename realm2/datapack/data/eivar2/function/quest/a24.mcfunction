execute unless score @s lvl matches 32.. run return run tellraw @s ["",{"text":"Нужен уровень 32.","color":"red"}]
execute if entity @s[tag=r2q24d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q24a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q24a
scoreboard players operation @s r2b24 = @s r2k_bogg
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Пепельный пёс","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 18 существ вида «Пепельный пёс» (ур. 32).","color":"white"}]
