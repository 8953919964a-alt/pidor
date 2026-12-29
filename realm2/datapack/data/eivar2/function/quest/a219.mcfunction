execute unless score @s lvl matches 81.. run return run tellraw @s ["",{"text":"Нужен уровень 81.","color":"red"}]
execute if entity @s[tag=r2q219d] run return run tellraw @s ["",{"text":"Задание уже выполнено.","color":"gray"}]
execute if entity @s[tag=r2q219a] run return run tellraw @s ["",{"text":"Задание уже взято.","color":"yellow"}]
execute unless entity @s[tag=r2_in] run return run tellraw @s ["",{"text":"Задания Реалма выдаются только внутри Реалма II.","color":"red"}]
tag @s add r2q219a
scoreboard players operation @s r2b219 = @s r2k_witc
tellraw @s ["",{"text":"✦ Задание взято: ","color":"gold"},{"text":"Зачистка: Коралловый собиратель","color":"yellow","bold":true},{"text":"  —  ","color":"gray"},{"text":"Убей 48 существ вида «Коралловый собиратель» (ур. 81).","color":"white"}]
