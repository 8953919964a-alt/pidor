execute unless entity @e[tag=npc_ilva,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q102 matches 0 run return 0
execute unless score @s lvl matches 1.. run return 0
scoreboard players set @s q102 1
scoreboard players set @s p102 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Солнцецвет","color":"yellow","italic":false},{"text":"\nСобери 6 солнцецветов на лугах (ПКМ по цветку).","color":"white","italic":false},{"text":"\nГде: около 20, 150","color":"gray","italic":false}]
function eivar:hud/track
execute as @a[scores={init=1}] if score @s q102 matches 0 run tag @s add qshare
execute as @a[tag=qshare] run scoreboard players set @s q102 1
execute as @a[tag=qshare] run scoreboard players set @s p102 0
execute as @a[tag=qshare] run tellraw @s ["",{"text":"✦ Общее задание принято: прогресс общий","color":"green","italic":false}]
execute as @a[tag=qshare] run tag @s remove qshare
