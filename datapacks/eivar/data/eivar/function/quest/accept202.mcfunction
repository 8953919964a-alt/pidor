execute unless entity @e[tag=npc_captain,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q202 matches 0 run return 0
execute unless score @s lvl matches 6..6 run return 0
scoreboard players set @s q202 1
scoreboard players set @s p202 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Охота: Чащобный ткач","color":"yellow","italic":false},{"text":"\nПовторяемое задание: убей 12.","color":"white","italic":false},{"text":"\nГде: около -90, 90","color":"gray","italic":false}]
function eivar:hud/track
