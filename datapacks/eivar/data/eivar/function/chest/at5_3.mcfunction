setblock -77 0 140 minecraft:chest
summon minecraft:interaction -76.5 0.5 140.5 {Tags:["chpt","ct3"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Заброшенная ферма","color":"yellow","italic":false}]
