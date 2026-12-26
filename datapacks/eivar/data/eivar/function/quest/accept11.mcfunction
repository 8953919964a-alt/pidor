execute unless entity @e[tag=npc_fisher,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q11 matches 0 run return 0
execute unless score @s lvl matches 9.. run return 0
execute unless score @s q10 matches 2 run return 0
scoreboard players set @s q11 1
scoreboard players set @s p11 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Мёртвая вода","color":"yellow","italic":false},{"text":"\nУтопленники лезут на гать. Уложи 8.","color":"white","italic":false},{"text":"\nГде: около -110, -20","color":"gray","italic":false}]
function eivar:hud/track
