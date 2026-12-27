execute unless entity @e[tag=npc_oswald,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q329 matches 0 run return 0
execute unless score @s lvl matches 27.. run return 0
execute unless score @s q328 matches 2 run return 0
scoreboard players set @s q329 1
scoreboard players set @s p329 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Аркх, Голос Бездны","color":"yellow","italic":false},{"text":"\nГлаварь этих мест - Аркх, Голос Бездны. Покончи с ним.","color":"white","italic":false},{"text":"\nГде: арена 152, -65","color":"gray","italic":false}]
function eivar:hud/track
execute as @a[scores={init=1}] if score @s q329 matches 0 run tag @s add qshare
execute as @a[tag=qshare] run scoreboard players set @s q329 1
execute as @a[tag=qshare] run scoreboard players set @s p329 0
execute as @a[tag=qshare] run tellraw @s ["",{"text":"✦ Общее задание принято: прогресс общий","color":"green","italic":false}]
execute as @a[tag=qshare] run tag @s remove qshare
