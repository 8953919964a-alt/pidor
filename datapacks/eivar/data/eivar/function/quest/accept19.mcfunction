execute unless entity @e[tag=npc_sage,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q19 matches 0 run return 0
execute unless score @s lvl matches 19.. run return 0
execute unless score @s q18 matches 2 run return 0
scoreboard players set @s q19 1
scoreboard players set @s p19 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Последний костёр","color":"yellow","italic":false},{"text":"\nШестой осколок у Пепельного Тирана. Найди изгнанника Каина.","color":"white","italic":false},{"text":"\nГде: Изгнанник Каин (70, -100)","color":"gray","italic":false}]
function eivar:hud/track
execute as @a[scores={init=1}] if score @s q19 matches 0 run tag @s add qshare
execute as @a[tag=qshare] run scoreboard players set @s q19 1
execute as @a[tag=qshare] run scoreboard players set @s p19 0
execute as @a[tag=qshare] run tellraw @s ["",{"text":"✦ Общее задание принято: прогресс общий","color":"green","italic":false}]
execute as @a[tag=qshare] run tag @s remove qshare
