advancement revoke @s only eivar:npc/ilva
scoreboard players enable @s ev
execute if score @s cls matches 0 run return run function eivar:player/choose
tellraw @s ["",{"text":"\n[Травница Ильва] ","color":"gold","italic":false,"bold":true},{"text":"Травы не врут. В отличие от людей.","color":"white","italic":false}]
playsound minecraft:entity.villager.ambient neutral @s
execute if score @s q102 matches 1 if score @s p102 matches 6.. run function eivar:quest/done102
execute if score @s q106 matches 1 if score @s p106 matches 6.. run function eivar:quest/done106
execute if score @s q102 matches 0 if score @s lvl matches 1.. run tellraw @s ["",{"text":"  ❗ Солнцецвет ","color":"yellow","italic":false},{"text":"[Принять]","color":"green","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 125"},"hoverEvent":{"action":"show_text","contents":"Собери 6 солнцецветов на лугах (ПКМ по цветку).\nНаграда: 90 опыта, 35 монет"}}]
execute if score @s q102 matches 1 run tellraw @s ["",{"text":"  … Солнцецвет: ещё не готово. ","color":"gray","italic":false},{"text":"около 20, 150","color":"dark_gray","italic":false}]
execute if score @s q106 matches 0 if score @s lvl matches 6.. if score @s q102 matches 2 run tellraw @s ["",{"text":"  ❗ Лунные колокольчики ","color":"yellow","italic":false},{"text":"[Принять]","color":"green","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 129"},"hoverEvent":{"action":"show_text","contents":"Нужно 6 лунных колокольчиков из чащи и топей.\nНаграда: 350 опыта, 100 монет"}}]
execute if score @s q106 matches 0 unless score @s lvl matches 6.. if score @s q102 matches 2 run tellraw @s ["",{"text":"  ✖ Лунные колокольчики: нужен уровень 6","color":"dark_gray","italic":false}]
execute if score @s q106 matches 1 run tellraw @s ["",{"text":"  … Лунные колокольчики: ещё не готово. ","color":"gray","italic":false},{"text":"около -80, 100","color":"dark_gray","italic":false}]
tellraw @s ["",{"text":"  ","color":"white","italic":false},{"text":"[Лавка]","color":"aqua","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 196"}},{"text":"  ","color":"white","italic":false},{"text":"[Изготовить]","color":"light_purple","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 199"}},{"text":"  ","color":"white","italic":false}]
