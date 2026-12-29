execute unless score @s lvl matches 30.. run return run tellraw @s ["",{"text":"Нужен уровень 30.","color":"red"}]
execute if entity @s[tag=r2q19d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q19a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q19a
scoreboard players operation @s r2b19 = @s r2k_husk
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Пепельный скиталец","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 8 существ вида «Пепельный скиталец» (ур. 30).","color":"white"}]
