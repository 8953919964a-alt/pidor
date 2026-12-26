execute unless entity @e[tag=npc_korv,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q354 matches 0 run return 0
execute unless score @s lvl matches 17..19 run return 0
scoreboard players set @s q354 1
scoreboard players set @s p354 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Контракт: Чумной Алхимик","color":"yellow","italic":false},{"text":"\nПовторяемый контракт: снова победи босса Чумной Алхимик.","color":"white","italic":false},{"text":"\nГде: арена 155, 50","color":"gray","italic":false}]
function eivar:hud/track
