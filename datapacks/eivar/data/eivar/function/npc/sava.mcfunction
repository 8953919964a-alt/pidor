advancement revoke @s only eivar:npc/sava
scoreboard players enable @s ev
execute if score @s cls matches 0 run return run function eivar:player/choose
tellraw @s ["",{"text":"\n[Охотник Савва] ","color":"gold","italic":false,"bold":true},{"text":"Тише. Зверь всё слышит.","color":"white","italic":false}]
playsound minecraft:entity.villager.ambient neutral @s
execute if score @s q101 matches 1 if score @s p101 matches 6.. run function eivar:quest/done101
execute if score @s q105 matches 1 if score @s p105 matches 5.. run function eivar:quest/done105
execute if score @s q201 matches 1 if score @s p201 matches 10.. run function eivar:quest/done201
execute if score @s q101 matches 0 if score @s lvl matches 1.. run tellraw @s ["",{"text":"  ❗ Шкуры на зиму ","color":"yellow","italic":false},{"text":"[Принять]","color":"green","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 124"},"hoverEvent":{"action":"show_text","contents":"Принеси 6 кабаньих шкур.\nНаграда: 90 опыта, 40 монет"}}]
execute if score @s q101 matches 1 run tellraw @s ["",{"text":"  … Шкуры на зиму: ещё не готово. ","color":"gray","italic":false},{"text":"Дикий кабанчик: 30, 150","color":"dark_gray","italic":false}]
execute if score @s q105 matches 0 if score @s lvl matches 6.. if score @s q101 matches 2 run tellraw @s ["",{"text":"  ❗ Ядовитая охота ","color":"yellow","italic":false},{"text":"[Принять]","color":"green","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 128"},"hoverEvent":{"action":"show_text","contents":"Принеси 5 ядовитых желёз.\nНаграда: 350 опыта, 110 монет"}}]
execute if score @s q105 matches 0 unless score @s lvl matches 6.. if score @s q101 matches 2 run tellraw @s ["",{"text":"  ✖ Ядовитая охота: нужен уровень 6","color":"dark_gray","italic":false}]
execute if score @s q105 matches 1 run tellraw @s ["",{"text":"  … Ядовитая охота: ещё не готово. ","color":"gray","italic":false},{"text":"Ядовитый ткач: -125, 80","color":"dark_gray","italic":false}]
execute if score @s q201 matches 0 if score @s lvl matches 1.. run tellraw @s ["",{"text":"  ❗ Охота: Дикий кабанчик ","color":"yellow","italic":false},{"text":"[Принять]","color":"green","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 140"},"hoverEvent":{"action":"show_text","contents":"Повторяемое задание: убей 10.\nНаграда: 120 опыта, 60 монет"}}]
execute if score @s q201 matches 1 run tellraw @s ["",{"text":"  … Охота: Дикий кабанчик: ещё не готово. ","color":"gray","italic":false},{"text":"около 30, 150","color":"dark_gray","italic":false}]
