execute unless entity @e[tag=npc_gordey,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q3 matches 0 run return 0
execute unless score @s lvl matches 2.. run return 0
execute unless score @s q2 matches 2 run return 0
scoreboard players set @s q3 1
scoreboard players set @s p3 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Знамя на востоке","color":"yellow","italic":false},{"text":"\nРазбойники встали лагерем на востоке. Перебей 6.","color":"white","italic":false},{"text":"\nГде: около 80, 110","color":"gray","italic":false}]
function eivar:hud/track
execute as @a[scores={init=1}] if score @s q3 matches 0 run tag @s add qshare
execute as @a[tag=qshare] run scoreboard players set @s q3 1
execute as @a[tag=qshare] run scoreboard players set @s p3 0
execute as @a[tag=qshare] run tellraw @s ["",{"text":"✦ Общее задание принято: прогресс общий","color":"green","italic":false}]
execute as @a[tag=qshare] run tag @s remove qshare
