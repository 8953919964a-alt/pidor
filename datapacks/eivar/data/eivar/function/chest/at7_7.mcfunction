setblock -56 0 152 minecraft:chest
summon minecraft:interaction -55.5 0.5 152.5 {Tags:["chpt","ct7"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Заброшенная ферма","color":"yellow","italic":false}]
