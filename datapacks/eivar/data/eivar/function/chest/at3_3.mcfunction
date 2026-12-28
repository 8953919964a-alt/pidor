setblock -101 0 110 minecraft:chest
summon minecraft:interaction -100.5 0.5 110.5 {Tags:["chpt","ct3"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Шепчущая чаща","color":"yellow","italic":false}]
