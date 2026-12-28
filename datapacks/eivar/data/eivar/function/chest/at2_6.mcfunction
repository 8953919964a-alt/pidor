setblock -64 0 -133 minecraft:chest
summon minecraft:interaction -63.5 0.5 -132.5 {Tags:["chpt","ct6"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Ледяной предел","color":"yellow","italic":false}]
