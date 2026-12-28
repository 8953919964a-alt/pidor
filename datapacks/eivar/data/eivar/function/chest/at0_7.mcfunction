setblock -96 0 -156 minecraft:chest
summon minecraft:interaction -95.5 0.5 -155.5 {Tags:["chpt","ct7"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Ледяной предел","color":"yellow","italic":false}]
