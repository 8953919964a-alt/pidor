setblock 151 0 96 minecraft:chest
summon minecraft:interaction 151.5 0.5 96.5 {Tags:["chpt","ct6"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Старый погост","color":"yellow","italic":false}]
