advancement revoke @s only eivar:npc/ranger
scoreboard players enable @s ev
execute if score @s cls matches 0 run return run function eivar:player/choose
tellraw @s ["",{"text":"\n[Следопыт Иней] ","color":"gold","italic":false,"bold":true},{"text":"Мороз честнее людей: убивает сразу.","color":"white","italic":false}]
playsound minecraft:entity.villager.ambient neutral @s
execute if score @s q16 matches 1 run function eivar:quest/done16
execute if score @s q17 matches 1 if score @s p17 matches 10.. run function eivar:quest/done17
execute if score @s q18 matches 1 if score @s p18 matches 1.. run function eivar:quest/done18
execute if score @s q112 matches 1 if score @s p112 matches 8.. run function eivar:quest/done112
execute if score @s q113 matches 1 if score @s p113 matches 1.. run function eivar:quest/done113
execute if score @s q17 matches 0 if score @s lvl matches 16.. if score @s q16 matches 2 run tellraw @s ["",{"text":"  ❗ Стрелы из метели ","color":"yellow","italic":false},{"text":"[Принять]","color":"green","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 117"},"hoverEvent":{"action":"show_text","contents":"Сними 10 ледяных стрелков.\nНаграда: 1300 опыта, 280 монет"}}]
execute if score @s q17 matches 0 unless score @s lvl matches 16.. if score @s q16 matches 2 run tellraw @s ["",{"text":"  ✖ Стрелы из метели: нужен уровень 16","color":"dark_gray","italic":false}]
execute if score @s q17 matches 1 run tellraw @s ["",{"text":"  … Стрелы из метели: ещё не готово. ","color":"gray","italic":false},{"text":"около -80, -115","color":"dark_gray","italic":false}]
execute if score @s q18 matches 0 if score @s lvl matches 18.. if score @s q17 matches 2 run tellraw @s ["",{"text":"  ❗ Стужная Сельга ","color":"yellow","italic":false},{"text":"[Принять]","color":"green","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 118"},"hoverEvent":{"action":"show_text","contents":"Ведьма плачет льдом на северо-западе. Прерви её песню.\nНаграда: 1800 опыта, 380 монет"}}]
execute if score @s q18 matches 0 unless score @s lvl matches 18.. if score @s q17 matches 2 run tellraw @s ["",{"text":"  ✖ Стужная Сельга: нужен уровень 18","color":"dark_gray","italic":false}]
execute if score @s q18 matches 1 run tellraw @s ["",{"text":"  … Стужная Сельга: ещё не готово. ","color":"gray","italic":false},{"text":"арена -115, -160","color":"dark_gray","italic":false}]
execute if score @s q112 matches 0 if score @s lvl matches 17.. run tellraw @s ["",{"text":"  ❗ Клыки для амулетов ","color":"yellow","italic":false},{"text":"[Принять]","color":"green","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 135"},"hoverEvent":{"action":"show_text","contents":"8 мёрзлых клыков.\nНаграда: 1200 опыта, 380 монет"}}]
execute if score @s q112 matches 0 unless score @s lvl matches 17.. run tellraw @s ["",{"text":"  ✖ Клыки для амулетов: нужен уровень 17","color":"dark_gray","italic":false}]
execute if score @s q112 matches 1 run tellraw @s ["",{"text":"  … Клыки для амулетов: ещё не готово. ","color":"gray","italic":false},{"text":"Мёрзлый мертвец: -80, -145","color":"dark_gray","italic":false}]
execute if score @s q113 matches 0 if score @s lvl matches 15.. run tellraw @s ["",{"text":"  ❗ Тайны севера ","color":"yellow","italic":false},{"text":"[Принять]","color":"green","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 136"},"hoverEvent":{"action":"show_text","contents":"Дойди до ледяного обелиска.\nНаграда: 600 опыта, 200 монет"}}]
execute if score @s q113 matches 0 unless score @s lvl matches 15.. run tellraw @s ["",{"text":"  ✖ Тайны севера: нужен уровень 15","color":"dark_gray","italic":false}]
execute if score @s q113 matches 1 run tellraw @s ["",{"text":"  … Тайны севера: ещё не готово. ","color":"gray","italic":false},{"text":"-60, -160","color":"dark_gray","italic":false}]
tellraw @s ["",{"text":"  ","color":"white","italic":false},{"text":"[Лавка]","color":"aqua","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 241"}},{"text":"  ","color":"white","italic":false}]
