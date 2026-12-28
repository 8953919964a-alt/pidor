setblock -62 0 142 minecraft:chest
summon minecraft:interaction -61.5 0.5 142.5 {Tags:["chpt","ct11"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Заброшенная ферма","color":"yellow","italic":false}]
