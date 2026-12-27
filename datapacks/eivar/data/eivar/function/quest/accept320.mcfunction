execute unless entity @e[tag=npc_sidor,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q320 matches 0 run return 0
execute unless score @s lvl matches 11.. run return 0
execute unless score @s q319 matches 2 run return 0
scoreboard players set @s q320 1
scoreboard players set @s p320 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Трофеи: Могильный прах","color":"yellow","italic":false},{"text":"\nПринеси 6 шт.: Могильный прах.","color":"white","italic":false},{"text":"\nГде: Неупокоенный: 140, 79","color":"gray","italic":false}]
function eivar:hud/track
execute as @a[scores={init=1}] if score @s q320 matches 0 run tag @s add qshare
execute as @a[tag=qshare] run scoreboard players set @s q320 1
execute as @a[tag=qshare] run scoreboard players set @s p320 0
execute as @a[tag=qshare] run tellraw @s ["",{"text":"✦ Общее задание принято: прогресс общий","color":"green","italic":false}]
execute as @a[tag=qshare] run tag @s remove qshare
