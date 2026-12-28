setblock 77 0 109 minecraft:chest
summon minecraft:interaction 77.5 0.5 109.5 {Tags:["chpt","ct4"],width:1.0f,height:1.0f,responsive:1b}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Лагерь Рваного Знамени","color":"yellow","italic":false}]
