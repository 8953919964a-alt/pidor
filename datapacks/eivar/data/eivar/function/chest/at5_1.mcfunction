setblock -86 0 84 minecraft:chest
summon minecraft:interaction -85.5 0.5 84.5 {Tags:["chpt","ct1"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Шепчущая чаща","color":"yellow","italic":false}]
