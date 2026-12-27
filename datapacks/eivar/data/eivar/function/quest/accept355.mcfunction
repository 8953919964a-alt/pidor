execute unless entity @e[tag=npc_korv,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q355 matches 0 run return 0
execute unless score @s lvl matches 21..23 run return 0
scoreboard players set @s q355 1
scoreboard players set @s p355 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Контракт: Громовой Жрец","color":"yellow","italic":false},{"text":"\nПовторяемый контракт: снова победи босса Громовой Жрец.","color":"white","italic":false},{"text":"\nГде: арена -150, -95","color":"gray","italic":false}]
function eivar:hud/track
execute as @a[scores={init=1}] if score @s q355 matches 0 run tag @s add qshare
execute as @a[tag=qshare] run scoreboard players set @s q355 1
execute as @a[tag=qshare] run scoreboard players set @s p355 0
execute as @a[tag=qshare] run tellraw @s ["",{"text":"✦ Общее задание принято: прогресс общий","color":"green","italic":false}]
execute as @a[tag=qshare] run tag @s remove qshare
