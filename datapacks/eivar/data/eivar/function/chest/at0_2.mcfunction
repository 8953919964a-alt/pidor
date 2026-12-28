setblock -65 0 153 minecraft:chest
summon minecraft:interaction -64.5 0.5 153.5 {Tags:["chpt","ct2"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Заброшенная ферма","color":"yellow","italic":false}]
