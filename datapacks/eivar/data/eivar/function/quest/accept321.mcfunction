execute unless entity @e[tag=npc_sidor,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q321 matches 0 run return 0
execute unless score @s lvl matches 12.. run return 0
execute unless score @s q320 matches 2 run return 0
scoreboard players set @s q321 1
scoreboard players set @s p321 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Угроза: Костяной стрелок","color":"yellow","italic":false},{"text":"\nУничтожь 8 врагов: Костяной стрелок.","color":"white","italic":false},{"text":"\nГде: около 155, 77","color":"gray","italic":false}]
function eivar:hud/track
