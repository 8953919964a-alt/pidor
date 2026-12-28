setblock 67 0 140 minecraft:chest
summon minecraft:interaction 67.5 0.5 140.5 {Tags:["chpt","ct11"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Бухта Мёртвого прилива","color":"yellow","italic":false}]
