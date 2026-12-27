execute unless entity @e[tag=npc_sage,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q41 matches 0 run return 0
execute unless score @s lvl matches 9.. run return 0
scoreboard players set @s q41 1
scoreboard players set @s p41 0
execute if entity @s[tag=got_mirror] run scoreboard players set @s p41 1
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Отражение в стекле","color":"yellow","italic":false},{"text":"\nРыцарь на юго-востоке носит зеркальный щит. Пока щит светится, не бей.","color":"white","italic":false},{"text":"\nГде: арена 150, 145","color":"gray","italic":false}]
function eivar:hud/track
execute as @a[scores={init=1}] if score @s q41 matches 0 run tag @s add qshare
execute as @a[tag=qshare] run scoreboard players set @s q41 1
execute as @a[tag=qshare] run scoreboard players set @s p41 0
execute as @a[tag=qshare] run tellraw @s ["",{"text":"✦ Общее задание принято: прогресс общий","color":"green","italic":false}]
execute as @a[tag=qshare] run tag @s remove qshare
