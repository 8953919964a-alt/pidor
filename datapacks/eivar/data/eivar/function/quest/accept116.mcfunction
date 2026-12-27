execute unless entity @e[tag=npc_captain,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q116 matches 0 run return 0
execute unless score @s lvl matches 4.. run return 0
execute unless score @s q6 matches 2 run return 0
scoreboard players set @s q116 1
scoreboard players set @s p116 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Дозор на стенах","color":"yellow","italic":false},{"text":"\nОчисти дороги: 10 браконьеров.","color":"white","italic":false},{"text":"\nГде: около 105, 100","color":"gray","italic":false}]
function eivar:hud/track
execute as @a[scores={init=1}] if score @s q116 matches 0 run tag @s add qshare
execute as @a[tag=qshare] run scoreboard players set @s q116 1
execute as @a[tag=qshare] run scoreboard players set @s p116 0
execute as @a[tag=qshare] run tellraw @s ["",{"text":"✦ Общее задание принято: прогресс общий","color":"green","italic":false}]
execute as @a[tag=qshare] run tag @s remove qshare
