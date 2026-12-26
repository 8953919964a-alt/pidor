execute unless entity @e[tag=npc_bram,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s q6 matches 0 run return 0
execute unless score @s lvl matches 1.. run return 0
execute unless score @s q5 matches 2 run return 0
scoreboard players set @s q6 1
scoreboard players set @s p6 0
tellraw @s ["",{"text":"✔ Задание принято: ","color":"green","italic":false},{"text":"Дорога в Альденгард","color":"yellow","italic":false},{"text":"\nОтнеси моё письмо капитану Варде в город к северу.","color":"white","italic":false},{"text":"\nГде: Капитан Варда (0, 30)","color":"gray","italic":false}]
function eivar:hud/track
