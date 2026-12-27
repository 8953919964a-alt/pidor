execute unless entity @e[tag=npc_bram,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q1 matches 0 run return 0
execute unless score @s lvl matches 1.. run return 0
scoreboard players set @s q1 1
scoreboard players set @s p1 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Кто ты?","color":"yellow","italic":false},{"text":"\nПознакомься с кузнецом Гордеем у восточного края деревни. Без клинка тут не выжить.","color":"white","italic":false},{"text":"\nГде: Кузнец Гордей (14, 138)","color":"gray","italic":false}]
function eivar:hud/track
execute as @a[scores={init=1}] if score @s q1 matches 0 run tag @s add qshare
execute as @a[tag=qshare] run scoreboard players set @s q1 1
execute as @a[tag=qshare] run scoreboard players set @s p1 0
execute as @a[tag=qshare] run tellraw @s ["",{"text":"✦ Общее задание принято: прогресс общий","color":"green","italic":false}]
execute as @a[tag=qshare] run tag @s remove qshare
