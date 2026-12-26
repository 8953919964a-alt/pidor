execute unless entity @e[tag=npc_miner,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q14 matches 0 run return 0
execute unless score @s lvl matches 12.. run return 0
execute unless score @s q13 matches 2 run return 0
scoreboard players set @s q14 1
scoreboard players set @s p14 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Безумие в штольнях","color":"yellow","italic":false},{"text":"\nОстанови 10 обезумевших рудокопов.","color":"white","italic":false},{"text":"\nГде: около 110, 0","color":"gray","italic":false}]
function eivar:hud/track
