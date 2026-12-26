execute unless entity @e[tag=npc_sage,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q13 matches 0 run return 0
execute unless score @s lvl matches 11.. run return 0
execute unless score @s q12 matches 2 run return 0
scoreboard players set @s q13 1
scoreboard players set @s p13 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Медный кряж","color":"yellow","italic":false},{"text":"\nЧетвёртый осколок унесли рудокопы. Поговори со штейгером Дарьей на востоке.","color":"white","italic":false},{"text":"\nГде: Штейгер Дарья (90, -5)","color":"gray","italic":false}]
function eivar:hud/track
