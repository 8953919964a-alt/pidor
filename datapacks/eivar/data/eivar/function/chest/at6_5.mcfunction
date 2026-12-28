setblock 138 0 80 minecraft:chest
summon minecraft:interaction 138.5 0.5 80.5 {Tags:["chpt","ct5"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Старый погост","color":"yellow","italic":false}]
