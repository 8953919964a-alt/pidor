execute unless entity @e[tag=npc_zhdan,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q317 matches 0 run return 0
execute unless score @s lvl matches 9.. run return 0
execute unless score @s q316 matches 2 run return 0
scoreboard players set @s q317 1
scoreboard players set @s p317 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Лунная Волчица Рэна","color":"yellow","italic":false},{"text":"\nГлаварь этих мест - Лунная Волчица Рэна. Покончи с ним.","color":"white","italic":false},{"text":"\nГде: арена -144, 34","color":"gray","italic":false}]
function eivar:hud/track
