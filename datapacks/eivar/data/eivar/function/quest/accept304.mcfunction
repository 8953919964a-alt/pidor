execute unless entity @e[tag=npc_marta,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q304 matches 0 run return 0
execute unless score @s lvl matches 3.. run return 0
execute unless score @s q303 matches 2 run return 0
scoreboard players set @s q304 1
scoreboard players set @s p304 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Заказ: Проклятая солома","color":"yellow","italic":false},{"text":"\nПринеси 6 шт.: Проклятая солома.","color":"white","italic":false},{"text":"\nГде: Ожившее пугало: -65, 142","color":"gray","italic":false}]
function eivar:hud/track
