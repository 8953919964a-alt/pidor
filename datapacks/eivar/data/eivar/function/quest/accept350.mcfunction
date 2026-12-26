execute unless entity @e[tag=npc_korv,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q350 matches 0 run return 0
execute unless score @s lvl matches 15..17 run return 0
scoreboard players set @s q350 1
scoreboard players set @s p350 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Контракт: Костяной Пастырь","color":"yellow","italic":false},{"text":"\nПовторяемый контракт: снова победи босса Костяной Пастырь.","color":"white","italic":false},{"text":"\nГде: арена 152, 84","color":"gray","italic":false}]
function eivar:hud/track
