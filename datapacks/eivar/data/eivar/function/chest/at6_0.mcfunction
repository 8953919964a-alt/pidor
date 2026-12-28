setblock -132 0 31 minecraft:chest
summon minecraft:interaction -131.5 0.5 31.5 {Tags:["chpt","ct0"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Лунный лог","color":"yellow","italic":false}]
