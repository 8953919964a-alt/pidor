setblock -77 0 70 minecraft:chest
summon minecraft:interaction -76.5 0.5 70.5 {Tags:["chpt","ct9"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Шепчущая чаща","color":"yellow","italic":false}]
