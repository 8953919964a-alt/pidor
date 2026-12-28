setblock -125 0 -58 minecraft:chest
summon minecraft:interaction -124.5 0.5 -57.5 {Tags:["chpt","ct9"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Гнилые топи","color":"yellow","italic":false}]
