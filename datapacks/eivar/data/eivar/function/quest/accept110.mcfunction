execute unless entity @e[tag=npc_miner,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q110 matches 0 run return 0
execute unless score @s lvl matches 13.. run return 0
scoreboard players set @s q110 1
scoreboard players set @s p110 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Звёздное серебро","color":"yellow","italic":false},{"text":"\nНайди 6 кусков звёздного серебра в дальних жилах.","color":"white","italic":false},{"text":"\nГде: около 160, -45","color":"gray","italic":false}]
function eivar:hud/track
execute as @a[scores={init=1}] if score @s q110 matches 0 run tag @s add qshare
execute as @a[tag=qshare] run scoreboard players set @s q110 1
execute as @a[tag=qshare] run scoreboard players set @s p110 0
execute as @a[tag=qshare] run tellraw @s ["",{"text":"✦ Общее задание принято: прогресс общий","color":"green","italic":false}]
execute as @a[tag=qshare] run tag @s remove qshare
