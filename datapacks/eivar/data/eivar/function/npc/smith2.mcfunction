advancement revoke @s only eivar:npc/smith2
scoreboard players enable @s ev
execute if score @s cls matches 0 run return run function eivar:player/choose
tellraw @s ["",{"text":"\n[Мастер Торвальд] ","color":"gold","italic":false,"bold":true},{"text":"Звезда заточки капризна. Выше +4 может и откатиться.","color":"white","italic":false}]
playsound minecraft:entity.villager.ambient neutral @s
execute if score @s q108 matches 1 if score @s p108 matches 10.. run function eivar:quest/done108
execute if score @s q108 matches 0 if score @s lvl matches 8.. run tellraw @s ["",{"text":"  ❗ Медь для города ","color":"yellow","italic":false},{"text":"[Принять]","color":"green","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 131"},"hoverEvent":{"action":"show_text","contents":"Добудь 10 медной руды в кряже.\nНаграда: 400 опыта, 150 монет"}}]
execute if score @s q108 matches 0 unless score @s lvl matches 8.. run tellraw @s ["",{"text":"  ✖ Медь для города: нужен уровень 8","color":"dark_gray","italic":false}]
execute if score @s q108 matches 1 run tellraw @s ["",{"text":"  … Медь для города: ещё не готово. ","color":"gray","italic":false},{"text":"около 105, 10","color":"dark_gray","italic":false}]
tellraw @s ["",{"text":"  ","color":"white","italic":false},{"text":"[Лавка]","color":"aqua","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 225"}},{"text":"  ","color":"white","italic":false},{"text":"[Изготовить]","color":"light_purple","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 229"}},{"text":"  ","color":"white","italic":false},{"text":"[Заточить оружие в руке]","color":"yellow","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 214"},"hoverEvent":{"action":"show_text","contents":"1 звезда и 40 монет. До +3 всегда удачно, дальше 80-20%. ПРИ НЕУДАЧЕ ОРУЖИЕ ЛОМАЕТСЯ!"}},{"text":"  ","color":"white","italic":false}]
