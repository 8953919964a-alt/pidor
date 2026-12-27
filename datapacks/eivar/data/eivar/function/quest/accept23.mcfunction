execute unless entity @e[tag=npc_sage,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q23 matches 0 run return 0
execute unless score @s lvl matches 23.. run return 0
execute unless score @s q22 matches 2 run return 0
scoreboard players set @s q23 1
scoreboard players set @s p23 0
execute if entity @s[tag=got_king] run scoreboard players set @s p23 1
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Забытый Король","color":"yellow","italic":false},{"text":"\nСедьмой осколок носит сам Эйвар. Заверши историю.","color":"white","italic":false},{"text":"\nГде: арена 0, -160","color":"gray","italic":false}]
function eivar:hud/track
execute as @a[scores={init=1}] if score @s q23 matches 0 run tag @s add qshare
execute as @a[tag=qshare] run scoreboard players set @s q23 1
execute as @a[tag=qshare] run scoreboard players set @s p23 0
execute as @a[tag=qshare] run tellraw @s ["",{"text":"✦ Общее задание принято: прогресс общий","color":"green","italic":false}]
execute as @a[tag=qshare] run tag @s remove qshare
