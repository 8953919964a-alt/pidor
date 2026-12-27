execute unless entity @e[tag=npc_miner,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q203 matches 0 run return 0
execute unless score @s lvl matches 12..13 run return 0
scoreboard players set @s q203 1
scoreboard players set @s p203 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Охота: Обезумевший рудокоп","color":"yellow","italic":false},{"text":"\nПовторяемое задание: убей 15.","color":"white","italic":false},{"text":"\nГде: около 110, 0","color":"gray","italic":false}]
function eivar:hud/track
execute as @a[scores={init=1}] if score @s q203 matches 0 run tag @s add qshare
execute as @a[tag=qshare] run scoreboard players set @s q203 1
execute as @a[tag=qshare] run scoreboard players set @s p203 0
execute as @a[tag=qshare] run tellraw @s ["",{"text":"✦ Общее задание принято: прогресс общий","color":"green","italic":false}]
execute as @a[tag=qshare] run tag @s remove qshare
