advancement revoke @s only eivar:npc/lira
scoreboard players enable @s ev
execute if score @s cls matches 0 run return run function eivar:player/choose
tellraw @s ["",{"text":"\n[Лира] ","color":"gold","italic":false,"bold":true},{"text":"Мой брат ушёл в чащу и не вернулся...","color":"white","italic":false}]
playsound minecraft:entity.villager.ambient neutral @s
execute if score @s q103 matches 1 if score @s p103 matches 1.. run function eivar:quest/done103
execute if score @s q103 matches 0 if score @s lvl matches 4.. run tellraw @s ["",{"text":"  ❗ Брат Лиры ","color":"yellow","italic":false},{"text":"[Принять]","color":"green","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 126"},"hoverEvent":{"action":"show_text","contents":"Найди охотничью стоянку в чаще, где видели брата.\nНаграда: 250 опыта, 60 монет"}}]
execute if score @s q103 matches 0 unless score @s lvl matches 4.. run tellraw @s ["",{"text":"  ✖ Брат Лиры: нужен уровень 4","color":"dark_gray","italic":false}]
execute if score @s q103 matches 1 run tellraw @s ["",{"text":"  … Брат Лиры: ещё не готово. ","color":"gray","italic":false},{"text":"-120, 95","color":"dark_gray","italic":false}]
execute if score @s q104 matches 0 if score @s lvl matches 1.. if score @s q103 matches 2 run tellraw @s ["",{"text":"  ❗ Медальон ","color":"yellow","italic":false},{"text":"[Принять]","color":"green","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 127"},"hoverEvent":{"action":"show_text","contents":"Покажи найденный медальон старосте.\nНаграда: 200 опыта, 100 монет"}}]
