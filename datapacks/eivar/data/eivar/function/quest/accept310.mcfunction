execute unless entity @e[tag=npc_rik,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q310 matches 0 run return 0
execute unless score @s lvl matches 6.. run return 0
execute unless score @s q309 matches 2 run return 0
scoreboard players set @s q310 1
scoreboard players set @s p310 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Заказ: Пиратский дублон","color":"yellow","italic":false},{"text":"\nПринеси 6 шт.: Пиратский дублон.","color":"white","italic":false},{"text":"\nГде: Корсар: 62, 140","color":"gray","italic":false}]
function eivar:hud/track
execute as @a[scores={init=1}] if score @s q310 matches 0 run tag @s add qshare
execute as @a[tag=qshare] run scoreboard players set @s q310 1
execute as @a[tag=qshare] run scoreboard players set @s p310 0
execute as @a[tag=qshare] run tellraw @s ["",{"text":"✦ Общее задание принято: прогресс общий","color":"green","italic":false}]
execute as @a[tag=qshare] run tag @s remove qshare
