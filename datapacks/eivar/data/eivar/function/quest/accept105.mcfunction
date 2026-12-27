execute unless entity @e[tag=npc_sava,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q105 matches 0 run return 0
execute unless score @s lvl matches 6.. run return 0
execute unless score @s q101 matches 2 run return 0
scoreboard players set @s q105 1
scoreboard players set @s p105 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Ядовитая охота","color":"yellow","italic":false},{"text":"\nПринеси 5 ядовитых желёз.","color":"white","italic":false},{"text":"\nГде: Ядовитый ткач: -125, 80","color":"gray","italic":false}]
function eivar:hud/track
execute as @a[scores={init=1}] if score @s q105 matches 0 run tag @s add qshare
execute as @a[tag=qshare] run scoreboard players set @s q105 1
execute as @a[tag=qshare] run scoreboard players set @s p105 0
execute as @a[tag=qshare] run tellraw @s ["",{"text":"✦ Общее задание принято: прогресс общий","color":"green","italic":false}]
execute as @a[tag=qshare] run tag @s remove qshare
