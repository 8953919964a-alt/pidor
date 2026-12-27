execute unless entity @e[tag=npc_sage,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q16 matches 0 run return 0
execute unless score @s lvl matches 15.. run return 0
execute unless score @s q15 matches 2 run return 0
scoreboard players set @s q16 1
scoreboard players set @s p16 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Северная застава","color":"yellow","italic":false},{"text":"\nПятый осколок подо льдом. Ищи следопыта Иней.","color":"white","italic":false},{"text":"\nГде: Следопыт Иней (-62, -105)","color":"gray","italic":false}]
function eivar:hud/track
execute as @a[scores={init=1}] if score @s q16 matches 0 run tag @s add qshare
execute as @a[tag=qshare] run scoreboard players set @s q16 1
execute as @a[tag=qshare] run scoreboard players set @s p16 0
execute as @a[tag=qshare] run tellraw @s ["",{"text":"✦ Общее задание принято: прогресс общий","color":"green","italic":false}]
execute as @a[tag=qshare] run tag @s remove qshare
