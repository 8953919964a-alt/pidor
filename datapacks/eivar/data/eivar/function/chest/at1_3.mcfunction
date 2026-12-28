setblock -156 0 27 minecraft:chest
summon minecraft:interaction -155.5 0.5 27.5 {Tags:["chpt","ct3"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Лунный лог","color":"yellow","italic":false}]
