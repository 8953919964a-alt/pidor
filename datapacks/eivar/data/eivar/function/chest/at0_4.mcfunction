setblock 150 0 94 minecraft:chest
summon minecraft:interaction 150.5 0.5 94.5 {Tags:["chpt","ct4"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Старый погост","color":"yellow","italic":false}]
