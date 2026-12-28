setblock -74 0 157 minecraft:chest
summon minecraft:interaction -73.5 0.5 157.5 {Tags:["chpt","ct9"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Заброшенная ферма","color":"yellow","italic":false}]
