setblock 40 0 147 minecraft:chest
summon minecraft:interaction 40.5 0.5 147.5 {Tags:["chpt","ct8"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Бухта Мёртвого прилива","color":"yellow","italic":false}]
