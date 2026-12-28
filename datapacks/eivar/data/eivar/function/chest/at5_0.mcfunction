setblock 45 0 151 minecraft:chest
summon minecraft:interaction 45.5 0.5 151.5 {Tags:["chpt","ct0"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Бухта Мёртвого прилива","color":"yellow","italic":false}]
