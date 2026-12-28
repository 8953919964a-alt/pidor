setblock -134 0 117 minecraft:chest
summon minecraft:interaction -133.5 0.5 117.5 {Tags:["chpt","ct5"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Шепчущая чаща","color":"yellow","italic":false}]
