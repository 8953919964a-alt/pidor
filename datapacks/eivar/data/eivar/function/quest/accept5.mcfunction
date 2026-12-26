execute unless entity @e[tag=npc_bram,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q5 matches 0 run return 0
execute unless score @s lvl matches 4.. run return 0
execute unless score @s q4 matches 2 run return 0
scoreboard players set @s q5 1
scoreboard players set @s p5 0
execute if entity @s[tag=got_rook] run scoreboard players set @s p5 1
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Атаман Грач","color":"yellow","italic":false},{"text":"\nНашивки Грача. У него осколок, от которого люди звереют. Убей атамана в дальнем углу лагеря.","color":"white","italic":false},{"text":"\nГде: арена 118, 130","color":"gray","italic":false}]
function eivar:hud/track
