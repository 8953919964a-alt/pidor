setblock -80 0 -137 minecraft:chest
summon minecraft:interaction -79.5 0.5 -136.5 {Tags:["chpt","ct5"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Ледяной предел","color":"yellow","italic":false}]
