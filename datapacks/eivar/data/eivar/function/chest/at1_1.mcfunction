setblock -67 0 -148 minecraft:chest
summon minecraft:interaction -66.5 0.5 -147.5 {Tags:["chpt","ct1"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Ледяной предел","color":"yellow","italic":false}]
