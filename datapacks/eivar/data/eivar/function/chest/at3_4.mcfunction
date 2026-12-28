setblock 97 0 128 minecraft:chest
summon minecraft:interaction 97.5 0.5 128.5 {Tags:["chpt","ct4"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Лагерь Рваного Знамени","color":"yellow","italic":false}]
