advancement revoke @s only eivar:npc/captain
scoreboard players enable @s ev
execute if score @s cls matches 0 run return run function eivar:player/choose
tellraw @s ["",{"text":"\n[Капитан Варда] ","color":"gold","italic":false,"bold":true},{"text":"В городе мечи держат в ножнах. За стенами другое дело.","color":"white","italic":false}]
playsound minecraft:entity.villager.ambient neutral @s
execute if score @s q6 matches 1 run function eivar:quest/done6
execute if score @s q7 matches 1 if score @s p7 matches 8.. run function eivar:quest/done7
execute if score @s q8 matches 1 if score @s p8 matches 1.. run function eivar:quest/done8
execute if score @s q116 matches 1 if score @s p116 matches 10.. run function eivar:quest/done116
execute if score @s q202 matches 1 if score @s p202 matches 12.. run function eivar:quest/done202
execute if score @s q7 matches 0 if score @s lvl matches 5.. if score @s q6 matches 2 run tellraw @s ["",{"text":"  ❗ Паутина в чаще ","color":"yellow","italic":false},{"text":"[Принять]","color":"green","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 107"},"hoverEvent":{"action":"show_text","contents":"Ткачи из западной чащи душат дороги. Убей 8.\nНаграда: 300 опыта, 90 монет"}}]
execute if score @s q7 matches 0 unless score @s lvl matches 5.. if score @s q6 matches 2 run tellraw @s ["",{"text":"  ✖ Паутина в чаще: нужен уровень 5","color":"dark_gray","italic":false}]
execute if score @s q7 matches 1 run tellraw @s ["",{"text":"  … Паутина в чаще: ещё не готово. ","color":"gray","italic":false},{"text":"около -90, 90","color":"dark_gray","italic":false}]
execute if score @s q8 matches 0 if score @s lvl matches 7.. if score @s q7 matches 2 run tellraw @s ["",{"text":"  ❗ Морра ","color":"yellow","italic":false},{"text":"[Принять]","color":"green","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 108"},"hoverEvent":{"action":"show_text","contents":"Прядильщица Морра хранит второй осколок в сердце чащи.\nНаграда: 500 опыта, 150 монет"}}]
execute if score @s q8 matches 0 unless score @s lvl matches 7.. if score @s q7 matches 2 run tellraw @s ["",{"text":"  ✖ Морра: нужен уровень 7","color":"dark_gray","italic":false}]
execute if score @s q8 matches 1 run tellraw @s ["",{"text":"  … Морра: ещё не готово. ","color":"gray","italic":false},{"text":"арена -140, 105","color":"dark_gray","italic":false}]
execute if score @s q9 matches 0 if score @s lvl matches 1.. if score @s q8 matches 2 run tellraw @s ["",{"text":"  ❗ Летописец ","color":"yellow","italic":false},{"text":"[Принять]","color":"green","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 109"},"hoverEvent":{"action":"show_text","contents":"Покажи осколки летописцу Орму на площади.\nНаграда: 200 опыта, 40 монет"}}]
execute if score @s q116 matches 0 if score @s lvl matches 4.. if score @s q6 matches 2 run tellraw @s ["",{"text":"  ❗ Дозор на стенах ","color":"yellow","italic":false},{"text":"[Принять]","color":"green","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 139"},"hoverEvent":{"action":"show_text","contents":"Очисти дороги: 10 браконьеров.\nНаграда: 350 опыта, 130 монет"}}]
execute if score @s q116 matches 0 unless score @s lvl matches 4.. if score @s q6 matches 2 run tellraw @s ["",{"text":"  ✖ Дозор на стенах: нужен уровень 4","color":"dark_gray","italic":false}]
execute if score @s q116 matches 1 run tellraw @s ["",{"text":"  … Дозор на стенах: ещё не готово. ","color":"gray","italic":false},{"text":"около 105, 100","color":"dark_gray","italic":false}]
execute if score @s q202 matches 0 if score @s lvl matches 6.. run tellraw @s ["",{"text":"  ❗ Охота: Чащобный ткач ","color":"yellow","italic":false},{"text":"[Принять]","color":"green","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 141"},"hoverEvent":{"action":"show_text","contents":"Повторяемое задание: убей 12.\nНаграда: 500 опыта, 180 монет"}}]
execute if score @s q202 matches 0 unless score @s lvl matches 6.. run tellraw @s ["",{"text":"  ✖ Охота: Чащобный ткач: нужен уровень 6","color":"dark_gray","italic":false}]
execute if score @s q202 matches 1 run tellraw @s ["",{"text":"  … Охота: Чащобный ткач: ещё не готово. ","color":"gray","italic":false},{"text":"около -90, 90","color":"dark_gray","italic":false}]
