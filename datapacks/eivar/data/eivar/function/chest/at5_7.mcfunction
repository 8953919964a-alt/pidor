setblock 160 0 73 minecraft:chest
summon minecraft:interaction 160.5 0.5 73.5 {Tags:["chpt","ct7"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Старый погост","color":"yellow","italic":false}]
