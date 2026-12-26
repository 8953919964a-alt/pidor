execute unless entity @e[tag=npc_zhdan,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q313 matches 0 run return 0
execute unless score @s lvl matches 7.. run return 0
scoreboard players set @s q313 1
scoreboard players set @s p313 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Зачистка: Лунный охотник","color":"yellow","italic":false},{"text":"\nПеребей 8 врагов: Лунный охотник.","color":"white","italic":false},{"text":"\nГде: около -156, 29","color":"gray","italic":false}]
function eivar:hud/track
