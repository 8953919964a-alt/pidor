setblock -102 0 -155 minecraft:chest
summon minecraft:interaction -101.5 0.5 -154.5 {Tags:["chpt","ct4"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Ледяной предел","color":"yellow","italic":false}]
