execute unless entity @e[tag=npc_fisher,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q12 matches 0 run return 0
execute unless score @s lvl matches 11.. run return 0
execute unless score @s q11 matches 2 run return 0
scoreboard players set @s q12 1
scoreboard players set @s p12 0
execute if entity @s[tag=got_bog] run scoreboard players set @s p12 1
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Хозяин Топи","color":"yellow","italic":false},{"text":"\nОн ждёт в самой глубине. Забери осколок.","color":"white","italic":false},{"text":"\nГде: арена -155, -60","color":"gray","italic":false}]
function eivar:hud/track
execute as @a[scores={init=1}] if score @s q12 matches 0 run tag @s add qshare
execute as @a[tag=qshare] run scoreboard players set @s q12 1
execute as @a[tag=qshare] run scoreboard players set @s p12 0
execute as @a[tag=qshare] run tellraw @s ["",{"text":"✦ Общее задание принято: прогресс общий","color":"green","italic":false}]
execute as @a[tag=qshare] run tag @s remove qshare
