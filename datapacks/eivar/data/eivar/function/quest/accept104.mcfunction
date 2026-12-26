execute unless entity @e[tag=npc_lira,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q104 matches 0 run return 0
execute unless score @s lvl matches 1.. run return 0
execute unless score @s q103 matches 2 run return 0
scoreboard players set @s q104 1
scoreboard players set @s p104 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Медальон","color":"yellow","italic":false},{"text":"\nПокажи найденный медальон старосте.","color":"white","italic":false},{"text":"\nГде: медальон у тебя; отнеси старосте","color":"gray","italic":false}]
function eivar:hud/track
