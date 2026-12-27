execute unless entity @e[tag=npc_gordey,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q2 matches 0 run return 0
execute unless score @s lvl matches 1.. run return 0
execute unless score @s q1 matches 2 run return 0
scoreboard players set @s q2 1
scoreboard players set @s p2 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Первая кровь","color":"yellow","italic":false},{"text":"\nКабанчики топчут огороды. Проучи 4 штуки на лугах вокруг деревни.","color":"white","italic":false},{"text":"\nГде: около 30, 150","color":"gray","italic":false}]
function eivar:hud/track
execute as @a[scores={init=1}] if score @s q2 matches 0 run tag @s add qshare
execute as @a[tag=qshare] run scoreboard players set @s q2 1
execute as @a[tag=qshare] run scoreboard players set @s p2 0
execute as @a[tag=qshare] run tellraw @s ["",{"text":"✦ Общее задание принято: прогресс общий","color":"green","italic":false}]
execute as @a[tag=qshare] run tag @s remove qshare
