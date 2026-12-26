execute unless entity @e[tag=npc_korv,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q341 matches 0 run return 0
execute unless score @s lvl matches 8..10 run return 0
scoreboard players set @s q341 1
scoreboard players set @s p341 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Контракт: Прядильщица Морра","color":"yellow","italic":false},{"text":"\nПовторяемый контракт: снова победи босса Прядильщица Морра.","color":"white","italic":false},{"text":"\nГде: арена -140, 105","color":"gray","italic":false}]
function eivar:hud/track
