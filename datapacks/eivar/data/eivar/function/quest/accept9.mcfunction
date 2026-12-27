execute unless entity @e[tag=npc_captain,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q9 matches 0 run return 0
execute unless score @s lvl matches 1.. run return 0
execute unless score @s q8 matches 2 run return 0
scoreboard players set @s q9 1
scoreboard players set @s p9 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Летописец","color":"yellow","italic":false},{"text":"\nПокажи осколки летописцу Орму на площади.","color":"white","italic":false},{"text":"\nГде: Летописец Орм (0, -18)","color":"gray","italic":false}]
function eivar:hud/track
execute as @a[scores={init=1}] if score @s q9 matches 0 run tag @s add qshare
execute as @a[tag=qshare] run scoreboard players set @s q9 1
execute as @a[tag=qshare] run scoreboard players set @s p9 0
execute as @a[tag=qshare] run tellraw @s ["",{"text":"✦ Общее задание принято: прогресс общий","color":"green","italic":false}]
execute as @a[tag=qshare] run tag @s remove qshare
