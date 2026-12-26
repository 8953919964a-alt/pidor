execute unless entity @e[tag=npc_korv,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q340 matches 0 run return 0
execute unless score @s lvl matches 5..7 run return 0
scoreboard players set @s q340 1
scoreboard players set @s p340 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Контракт: Атаман Грач","color":"yellow","italic":false},{"text":"\nПовторяемый контракт: снова победи босса Атаман Грач.","color":"white","italic":false},{"text":"\nГде: арена 118, 130","color":"gray","italic":false}]
function eivar:hud/track
