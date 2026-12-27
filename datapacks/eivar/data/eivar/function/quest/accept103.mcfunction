execute unless entity @e[tag=npc_lira,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q103 matches 0 run return 0
execute unless score @s lvl matches 4.. run return 0
scoreboard players set @s q103 1
scoreboard players set @s p103 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Брат Лиры","color":"yellow","italic":false},{"text":"\nНайди охотничью стоянку в чаще, где видели брата.","color":"white","italic":false},{"text":"\nГде: -120, 95","color":"gray","italic":false}]
function eivar:hud/track
execute as @a[scores={init=1}] if score @s q103 matches 0 run tag @s add qshare
execute as @a[tag=qshare] run scoreboard players set @s q103 1
execute as @a[tag=qshare] run scoreboard players set @s p103 0
execute as @a[tag=qshare] run tellraw @s ["",{"text":"✦ Общее задание принято: прогресс общий","color":"green","italic":false}]
execute as @a[tag=qshare] run tag @s remove qshare
