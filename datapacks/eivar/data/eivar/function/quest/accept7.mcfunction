execute unless entity @e[tag=npc_captain,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q7 matches 0 run return 0
execute unless score @s lvl matches 5.. run return 0
execute unless score @s q6 matches 2 run return 0
scoreboard players set @s q7 1
scoreboard players set @s p7 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Паутина в чаще","color":"yellow","italic":false},{"text":"\nТкачи из западной чащи душат дороги. Убей 8.","color":"white","italic":false},{"text":"\nГде: около -90, 90","color":"gray","italic":false}]
function eivar:hud/track
execute as @a[scores={init=1}] if score @s q7 matches 0 run tag @s add qshare
execute as @a[tag=qshare] run scoreboard players set @s q7 1
execute as @a[tag=qshare] run scoreboard players set @s p7 0
execute as @a[tag=qshare] run tellraw @s ["",{"text":"✦ Общее задание принято: прогресс общий","color":"green","italic":false}]
execute as @a[tag=qshare] run tag @s remove qshare
