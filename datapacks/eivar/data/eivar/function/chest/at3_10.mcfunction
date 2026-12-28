setblock -158 0 34 minecraft:chest
summon minecraft:interaction -157.5 0.5 34.5 {Tags:["chpt","ct10"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Лунный лог","color":"yellow","italic":false}]
