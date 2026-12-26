execute unless entity @e[tag=npc_smith2,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q108 matches 0 run return 0
execute unless score @s lvl matches 8.. run return 0
scoreboard players set @s q108 1
scoreboard players set @s p108 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Медь для города","color":"yellow","italic":false},{"text":"\nДобудь 10 медной руды в кряже.","color":"white","italic":false},{"text":"\nГде: около 105, 10","color":"gray","italic":false}]
function eivar:hud/track
