execute unless entity @e[tag=npc_sage,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q115 matches 0 run return 0
execute unless score @s lvl matches 2.. run return 0
scoreboard players set @s q115 1
scoreboard players set @s p115 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Утраченная летопись","color":"yellow","italic":false},{"text":"\nНайди 7 страниц летописи в тайниках по всему миру.","color":"white","italic":false},{"text":"\nГде: тайники (сундуки) по миру","color":"gray","italic":false}]
function eivar:hud/track
