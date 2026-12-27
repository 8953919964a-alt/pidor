execute unless entity @e[tag=npc_sage,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q10 matches 0 run return 0
execute unless score @s lvl matches 8.. run return 0
execute unless score @s q9 matches 2 run return 0
scoreboard players set @s q10 1
scoreboard players set @s p10 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Шёпот топей","color":"yellow","italic":false},{"text":"\nТретий осколок гниёт в топях на западе. Найди смотрителя Юрека.","color":"white","italic":false},{"text":"\nГде: Старый Юрек (-90, -25)","color":"gray","italic":false}]
function eivar:hud/track
execute as @a[scores={init=1}] if score @s q10 matches 0 run tag @s add qshare
execute as @a[tag=qshare] run scoreboard players set @s q10 1
execute as @a[tag=qshare] run scoreboard players set @s p10 0
execute as @a[tag=qshare] run tellraw @s ["",{"text":"✦ Общее задание принято: прогресс общий","color":"green","italic":false}]
execute as @a[tag=qshare] run tag @s remove qshare
