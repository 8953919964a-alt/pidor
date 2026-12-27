execute unless entity @e[tag=npc_zhdan,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q316 matches 0 run return 0
execute unless score @s lvl matches 8.. run return 0
execute unless score @s q315 matches 2 run return 0
scoreboard players set @s q316 1
scoreboard players set @s p316 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Заказ: Коготь берсерка","color":"yellow","italic":false},{"text":"\nПринеси 6 шт.: Коготь берсерка.","color":"white","italic":false},{"text":"\nГде: Лунный берсерк: -141, 27","color":"gray","italic":false}]
function eivar:hud/track
execute as @a[scores={init=1}] if score @s q316 matches 0 run tag @s add qshare
execute as @a[tag=qshare] run scoreboard players set @s q316 1
execute as @a[tag=qshare] run scoreboard players set @s p316 0
execute as @a[tag=qshare] run tellraw @s ["",{"text":"✦ Общее задание принято: прогресс общий","color":"green","italic":false}]
execute as @a[tag=qshare] run tag @s remove qshare
