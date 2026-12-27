execute unless entity @e[tag=npc_sidor,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q323 matches 0 run return 0
execute unless score @s lvl matches 13.. run return 0
execute unless score @s q322 matches 2 run return 0
scoreboard players set @s q323 1
scoreboard players set @s p323 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Костяной Пастырь","color":"yellow","italic":false},{"text":"\nГлаварь этих мест - Костяной Пастырь. Покончи с ним.","color":"white","italic":false},{"text":"\nГде: арена 152, 84","color":"gray","italic":false}]
function eivar:hud/track
execute as @a[scores={init=1}] if score @s q323 matches 0 run tag @s add qshare
execute as @a[tag=qshare] run scoreboard players set @s q323 1
execute as @a[tag=qshare] run scoreboard players set @s p323 0
execute as @a[tag=qshare] run tellraw @s ["",{"text":"✦ Общее задание принято: прогресс общий","color":"green","italic":false}]
execute as @a[tag=qshare] run tag @s remove qshare
