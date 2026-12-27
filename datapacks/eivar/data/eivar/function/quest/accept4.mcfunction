execute unless entity @e[tag=npc_gordey,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q4 matches 0 run return 0
execute unless score @s lvl matches 3.. run return 0
execute unless score @s q3 matches 2 run return 0
scoreboard players set @s q4 1
scoreboard players set @s p4 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Чужие нашивки","color":"yellow","italic":false},{"text":"\nПринеси 5 нашивок разбойников. Хочу знать, чьи они.","color":"white","italic":false},{"text":"\nГде: Разбойник: 80, 110","color":"gray","italic":false}]
function eivar:hud/track
execute as @a[scores={init=1}] if score @s q4 matches 0 run tag @s add qshare
execute as @a[tag=qshare] run scoreboard players set @s q4 1
execute as @a[tag=qshare] run scoreboard players set @s p4 0
execute as @a[tag=qshare] run tellraw @s ["",{"text":"✦ Общее задание принято: прогресс общий","color":"green","italic":false}]
execute as @a[tag=qshare] run tag @s remove qshare
