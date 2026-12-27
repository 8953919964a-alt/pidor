execute unless entity @e[tag=npc_korv,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q343 matches 0 run return 0
execute unless score @s lvl matches 15..17 run return 0
scoreboard players set @s q343 1
scoreboard players set @s p343 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Контракт: Каменный Дозорный","color":"yellow","italic":false},{"text":"\nПовторяемый контракт: снова победи босса Каменный Дозорный.","color":"white","italic":false},{"text":"\nГде: арена 155, -30","color":"gray","italic":false}]
function eivar:hud/track
execute as @a[scores={init=1}] if score @s q343 matches 0 run tag @s add qshare
execute as @a[tag=qshare] run scoreboard players set @s q343 1
execute as @a[tag=qshare] run scoreboard players set @s p343 0
execute as @a[tag=qshare] run tellraw @s ["",{"text":"✦ Общее задание принято: прогресс общий","color":"green","italic":false}]
execute as @a[tag=qshare] run tag @s remove qshare
