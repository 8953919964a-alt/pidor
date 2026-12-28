setblock -127 0 -59 minecraft:chest
summon minecraft:interaction -126.5 0.5 -58.5 {Tags:["chpt","ct2"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Гнилые топи","color":"yellow","italic":false}]
