setblock 141 0 79 minecraft:chest
summon minecraft:interaction 141.5 0.5 79.5 {Tags:["chpt","ct5"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Старый погост","color":"yellow","italic":false}]
