execute unless entity @e[tag=npc_korv,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q344 matches 0 run return 0
execute unless score @s lvl matches 19..21 run return 0
scoreboard players set @s q344 1
scoreboard players set @s p344 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Контракт: Стужная Сельга","color":"yellow","italic":false},{"text":"\nПовторяемый контракт: снова победи босса Стужная Сельга.","color":"white","italic":false},{"text":"\nГде: арена -115, -160","color":"gray","italic":false}]
function eivar:hud/track
execute as @a[scores={init=1}] if score @s q344 matches 0 run tag @s add qshare
execute as @a[tag=qshare] run scoreboard players set @s q344 1
execute as @a[tag=qshare] run scoreboard players set @s p344 0
execute as @a[tag=qshare] run tellraw @s ["",{"text":"✦ Общее задание принято: прогресс общий","color":"green","italic":false}]
execute as @a[tag=qshare] run tag @s remove qshare
