execute unless entity @e[tag=npc_sage,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q44 matches 0 run return 0
execute unless score @s lvl matches 21.. run return 0
scoreboard players set @s q44 1
scoreboard players set @s p44 0
execute if entity @s[tag=got_thunder] run scoreboard players set @s p44 1
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Глаз бури","color":"yellow","italic":false},{"text":"\nЖрец на западе зовёт грозу. Спасает только зелёный круг.","color":"white","italic":false},{"text":"\nГде: арена -150, -95","color":"gray","italic":false}]
function eivar:hud/track
execute as @a[scores={init=1}] if score @s q44 matches 0 run tag @s add qshare
execute as @a[tag=qshare] run scoreboard players set @s q44 1
execute as @a[tag=qshare] run scoreboard players set @s p44 0
execute as @a[tag=qshare] run tellraw @s ["",{"text":"✦ Общее задание принято: прогресс общий","color":"green","italic":false}]
execute as @a[tag=qshare] run tag @s remove qshare
