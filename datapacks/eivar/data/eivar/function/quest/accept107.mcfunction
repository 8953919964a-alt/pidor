execute unless entity @e[tag=npc_merchant,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q107 matches 0 run return 0
execute unless score @s lvl matches 5.. run return 0
scoreboard players set @s q107 1
scoreboard players set @s p107 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Шёлковый заказ","color":"yellow","italic":false},{"text":"\n10 мотков шёлка ткача, и я в долгу не останусь.","color":"white","italic":false},{"text":"\nГде: Чащобный ткач: -90, 90","color":"gray","italic":false}]
function eivar:hud/track
execute as @a[scores={init=1}] if score @s q107 matches 0 run tag @s add qshare
execute as @a[tag=qshare] run scoreboard players set @s q107 1
execute as @a[tag=qshare] run scoreboard players set @s p107 0
execute as @a[tag=qshare] run tellraw @s ["",{"text":"✦ Общее задание принято: прогресс общий","color":"green","italic":false}]
execute as @a[tag=qshare] run tag @s remove qshare
