setblock -87 0 100 minecraft:chest
summon minecraft:interaction -86.5 0.5 100.5 {Tags:["chpt","ct1"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Шепчущая чаща","color":"yellow","italic":false}]
