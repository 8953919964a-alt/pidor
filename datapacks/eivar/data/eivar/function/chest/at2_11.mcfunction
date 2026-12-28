setblock -157 0 23 minecraft:chest
summon minecraft:interaction -156.5 0.5 23.5 {Tags:["chpt","ct11"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Лунный лог","color":"yellow","italic":false}]
