setblock 152 0 -67 minecraft:chest
summon minecraft:interaction 152.5 0.5 -66.5 {Tags:["chpt","ct5"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Разлом Бездны","color":"yellow","italic":false}]
