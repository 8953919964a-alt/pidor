execute unless entity @e[tag=npc_marta,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q301 matches 0 run return 0
execute unless score @s lvl matches 2.. run return 0
scoreboard players set @s q301 1
scoreboard players set @s p301 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Зачистка: Полевой вор","color":"yellow","italic":false},{"text":"\nПеребей 8 врагов: Полевой вор.","color":"white","italic":false},{"text":"\nГде: около -80, 144","color":"gray","italic":false}]
function eivar:hud/track
