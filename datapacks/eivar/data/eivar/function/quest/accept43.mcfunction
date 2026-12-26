execute unless entity @e[tag=npc_sage,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q43 matches 0 run return 0
execute unless score @s lvl matches 17.. run return 0
scoreboard players set @s q43 1
scoreboard players set @s p43 0
execute if entity @s[tag=got_plague] run scoreboard players set @s p43 1
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Чумные колбы","color":"yellow","italic":false},{"text":"\nАлхимик к востоку от кряжа заливает землю ядом.","color":"white","italic":false},{"text":"\nГде: арена 155, 50","color":"gray","italic":false}]
function eivar:hud/track
