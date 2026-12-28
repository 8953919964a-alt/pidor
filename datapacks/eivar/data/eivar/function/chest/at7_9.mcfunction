setblock -88 0 -103 minecraft:chest
summon minecraft:interaction -87.5 0.5 -102.5 {Tags:["chpt","ct9"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Ледяной предел","color":"yellow","italic":false}]
