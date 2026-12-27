execute unless entity @e[tag=npc_sidor,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q324 matches 0 run return 0
execute unless score @s lvl matches 11..12 run return 0
scoreboard players set @s q324 1
scoreboard players set @s p324 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Охота: Костяной стрелок","color":"yellow","italic":false},{"text":"\nПовторяемое задание: убей 10.","color":"white","italic":false},{"text":"\nГде: около 155, 77","color":"gray","italic":false}]
function eivar:hud/track
execute as @a[scores={init=1}] if score @s q324 matches 0 run tag @s add qshare
execute as @a[tag=qshare] run scoreboard players set @s q324 1
execute as @a[tag=qshare] run scoreboard players set @s p324 0
execute as @a[tag=qshare] run tellraw @s ["",{"text":"✦ Общее задание принято: прогресс общий","color":"green","italic":false}]
execute as @a[tag=qshare] run tag @s remove qshare
