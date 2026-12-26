execute unless entity @e[tag=npc_oswald,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q326 matches 0 run return 0
execute unless score @s lvl matches 25.. run return 0
execute unless score @s q325 matches 2 run return 0
scoreboard players set @s q326 1
scoreboard players set @s p326 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Трофеи: Искра бездны","color":"yellow","italic":false},{"text":"\nПринеси 6 шт.: Искра бездны.","color":"white","italic":false},{"text":"\nГде: Бес разлома: 140, -81","color":"gray","italic":false}]
function eivar:hud/track
