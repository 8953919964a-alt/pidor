execute unless entity @e[tag=npc_korv,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q352 matches 0 run return 0
execute unless score @s lvl matches 9..11 run return 0
scoreboard players set @s q352 1
scoreboard players set @s p352 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Контракт: Зеркальный Рыцарь","color":"yellow","italic":false},{"text":"\nПовторяемый контракт: снова победи босса Зеркальный Рыцарь.","color":"white","italic":false},{"text":"\nГде: арена 150, 145","color":"gray","italic":false}]
function eivar:hud/track
