execute unless entity @e[tag=npc_captain,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q8 matches 0 run return 0
execute unless score @s lvl matches 7.. run return 0
execute unless score @s q7 matches 2 run return 0
scoreboard players set @s q8 1
scoreboard players set @s p8 0
execute if entity @s[tag=got_morra] run scoreboard players set @s p8 1
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Морра","color":"yellow","italic":false},{"text":"\nПрядильщица Морра хранит второй осколок в сердце чащи.","color":"white","italic":false},{"text":"\nГде: арена -140, 105","color":"gray","italic":false}]
function eivar:hud/track
execute as @a[scores={init=1}] if score @s q8 matches 0 run tag @s add qshare
execute as @a[tag=qshare] run scoreboard players set @s q8 1
execute as @a[tag=qshare] run scoreboard players set @s p8 0
execute as @a[tag=qshare] run tellraw @s ["",{"text":"✦ Общее задание принято: прогресс общий","color":"green","italic":false}]
execute as @a[tag=qshare] run tag @s remove qshare
