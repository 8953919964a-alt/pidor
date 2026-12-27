execute unless entity @e[tag=npc_sidor,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q322 matches 0 run return 0
execute unless score @s lvl matches 12.. run return 0
execute unless score @s q321 matches 2 run return 0
scoreboard players set @s q322 1
scoreboard players set @s p322 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Заказ: Костяная руна","color":"yellow","italic":false},{"text":"\nПринеси 6 шт.: Костяная руна.","color":"white","italic":false},{"text":"\nГде: Костяной стрелок: 155, 77","color":"gray","italic":false}]
function eivar:hud/track
execute as @a[scores={init=1}] if score @s q322 matches 0 run tag @s add qshare
execute as @a[tag=qshare] run scoreboard players set @s q322 1
execute as @a[tag=qshare] run scoreboard players set @s p322 0
execute as @a[tag=qshare] run tellraw @s ["",{"text":"✦ Общее задание принято: прогресс общий","color":"green","italic":false}]
execute as @a[tag=qshare] run tag @s remove qshare
