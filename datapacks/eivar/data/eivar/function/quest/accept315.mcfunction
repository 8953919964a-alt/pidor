execute unless entity @e[tag=npc_zhdan,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q315 matches 0 run return 0
execute unless score @s lvl matches 8.. run return 0
execute unless score @s q314 matches 2 run return 0
scoreboard players set @s q315 1
scoreboard players set @s p315 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Угроза: Лунный берсерк","color":"yellow","italic":false},{"text":"\nУничтожь 8 врагов: Лунный берсерк.","color":"white","italic":false},{"text":"\nГде: около -141, 27","color":"gray","italic":false}]
function eivar:hud/track
execute as @a[scores={init=1}] if score @s q315 matches 0 run tag @s add qshare
execute as @a[tag=qshare] run scoreboard players set @s q315 1
execute as @a[tag=qshare] run scoreboard players set @s p315 0
execute as @a[tag=qshare] run tellraw @s ["",{"text":"✦ Общее задание принято: прогресс общий","color":"green","italic":false}]
execute as @a[tag=qshare] run tag @s remove qshare
