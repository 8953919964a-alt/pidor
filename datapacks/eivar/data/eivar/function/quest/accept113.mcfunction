execute unless entity @e[tag=npc_ranger,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q113 matches 0 run return 0
execute unless score @s lvl matches 15.. run return 0
scoreboard players set @s q113 1
scoreboard players set @s p113 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Тайны севера","color":"yellow","italic":false},{"text":"\nДойди до ледяного обелиска.","color":"white","italic":false},{"text":"\nГде: -60, -160","color":"gray","italic":false}]
function eivar:hud/track
execute as @a[scores={init=1}] if score @s q113 matches 0 run tag @s add qshare
execute as @a[tag=qshare] run scoreboard players set @s q113 1
execute as @a[tag=qshare] run scoreboard players set @s p113 0
execute as @a[tag=qshare] run tellraw @s ["",{"text":"✦ Общее задание принято: прогресс общий","color":"green","italic":false}]
execute as @a[tag=qshare] run tag @s remove qshare
