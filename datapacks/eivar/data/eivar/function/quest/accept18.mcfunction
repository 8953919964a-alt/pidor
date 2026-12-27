execute unless entity @e[tag=npc_ranger,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q18 matches 0 run return 0
execute unless score @s lvl matches 18.. run return 0
execute unless score @s q17 matches 2 run return 0
scoreboard players set @s q18 1
scoreboard players set @s p18 0
execute if entity @s[tag=got_selga] run scoreboard players set @s p18 1
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Стужная Сельга","color":"yellow","italic":false},{"text":"\nВедьма плачет льдом на северо-западе. Прерви её песню.","color":"white","italic":false},{"text":"\nГде: арена -115, -160","color":"gray","italic":false}]
function eivar:hud/track
execute as @a[scores={init=1}] if score @s q18 matches 0 run tag @s add qshare
execute as @a[tag=qshare] run scoreboard players set @s q18 1
execute as @a[tag=qshare] run scoreboard players set @s p18 0
execute as @a[tag=qshare] run tellraw @s ["",{"text":"✦ Общее задание принято: прогресс общий","color":"green","italic":false}]
execute as @a[tag=qshare] run tag @s remove qshare
