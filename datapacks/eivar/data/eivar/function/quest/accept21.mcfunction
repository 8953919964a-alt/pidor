execute unless entity @e[tag=npc_exile,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q21 matches 0 run return 0
execute unless score @s lvl matches 22.. run return 0
execute unless score @s q20 matches 2 run return 0
scoreboard players set @s q21 1
scoreboard players set @s p21 0
execute if entity @s[tag=got_tyrant] run scoreboard players set @s p21 1
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Пепельный Тиран","color":"yellow","italic":false},{"text":"\nМой бывший командир. Даруй ему покой.","color":"white","italic":false},{"text":"\nГде: арена 135, -155","color":"gray","italic":false}]
function eivar:hud/track
execute as @a[scores={init=1}] if score @s q21 matches 0 run tag @s add qshare
execute as @a[tag=qshare] run scoreboard players set @s q21 1
execute as @a[tag=qshare] run scoreboard players set @s p21 0
execute as @a[tag=qshare] run tellraw @s ["",{"text":"✦ Общее задание принято: прогресс общий","color":"green","italic":false}]
execute as @a[tag=qshare] run tag @s remove qshare
