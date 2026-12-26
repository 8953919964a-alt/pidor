advancement revoke @s only eivar:npc/merchant
scoreboard players enable @s ev
execute if score @s cls matches 0 run return run function eivar:player/choose
tellraw @s ["",{"text":"\n[Торговка Мирра] ","color":"gold","italic":false,"bold":true},{"text":"Всё есть, и всё не даром!","color":"white","italic":false}]
playsound minecraft:entity.villager.ambient neutral @s
execute if score @s q107 matches 1 if score @s p107 matches 10.. run function eivar:quest/done107
execute if score @s q107 matches 0 if score @s lvl matches 5.. run tellraw @s ["",{"text":"  ❗ Шёлковый заказ ","color":"yellow","italic":false},{"text":"[Принять]","color":"green","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 130"},"hoverEvent":{"action":"show_text","contents":"10 мотков шёлка ткача, и я в долгу не останусь.\nНаграда: 300 опыта, 200 монет"}}]
execute if score @s q107 matches 0 unless score @s lvl matches 5.. run tellraw @s ["",{"text":"  ✖ Шёлковый заказ: нужен уровень 5","color":"dark_gray","italic":false}]
execute if score @s q107 matches 1 run tellraw @s ["",{"text":"  … Шёлковый заказ: ещё не готово. ","color":"gray","italic":false},{"text":"Чащобный ткач: -90, 90","color":"dark_gray","italic":false}]
tellraw @s ["",{"text":"  ","color":"white","italic":false},{"text":"[Лавка]","color":"aqua","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 215"}},{"text":"  ","color":"white","italic":false}]
