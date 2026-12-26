execute unless entity @e[tag=npc_marta,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q305 matches 0 run return 0
execute unless score @s lvl matches 4.. run return 0
execute unless score @s q304 matches 2 run return 0
scoreboard players set @s q305 1
scoreboard players set @s p305 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Соломенный Король","color":"yellow","italic":false},{"text":"\nГлаварь этих мест - Соломенный Король. Покончи с ним.","color":"white","italic":false},{"text":"\nГде: арена -68, 149","color":"gray","italic":false}]
function eivar:hud/track
