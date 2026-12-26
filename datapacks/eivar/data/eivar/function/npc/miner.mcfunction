advancement revoke @s only eivar:npc/miner
scoreboard players enable @s ev
execute if score @s cls matches 0 run return run function eivar:player/choose
tellraw @s ["",{"text":"\n[Штейгер Дарья] ","color":"gold","italic":false,"bold":true},{"text":"Кирку не бросай, рудокоп. И спину не подставляй.","color":"white","italic":false}]
playsound minecraft:entity.villager.ambient neutral @s
execute if score @s q13 matches 1 run function eivar:quest/done13
execute if score @s q14 matches 1 if score @s p14 matches 10.. run function eivar:quest/done14
execute if score @s q15 matches 1 if score @s p15 matches 1.. run function eivar:quest/done15
execute if score @s q110 matches 1 if score @s p110 matches 6.. run function eivar:quest/done110
execute if score @s q111 matches 1 if score @s p111 matches 8.. run function eivar:quest/done111
execute if score @s q203 matches 1 if score @s p203 matches 15.. run function eivar:quest/done203
execute if score @s q14 matches 0 if score @s lvl matches 12.. if score @s q13 matches 2 run tellraw @s ["",{"text":"  ❗ Безумие в штольнях ","color":"yellow","italic":false},{"text":"[Принять]","color":"green","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 114"},"hoverEvent":{"action":"show_text","contents":"Останови 10 обезумевших рудокопов.\nНаграда: 850 опыта, 200 монет"}}]
execute if score @s q14 matches 0 unless score @s lvl matches 12.. if score @s q13 matches 2 run tellraw @s ["",{"text":"  ✖ Безумие в штольнях: нужен уровень 12","color":"dark_gray","italic":false}]
execute if score @s q14 matches 1 run tellraw @s ["",{"text":"  … Безумие в штольнях: ещё не готово. ","color":"gray","italic":false},{"text":"около 110, 0","color":"dark_gray","italic":false}]
execute if score @s q15 matches 0 if score @s lvl matches 14.. if score @s q14 matches 2 run tellraw @s ["",{"text":"  ❗ Каменный Дозорный ","color":"yellow","italic":false},{"text":"[Принять]","color":"green","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 115"},"hoverEvent":{"action":"show_text","contents":"Дозорный проснулся за кряжем. Разбей его.\nНаграда: 1200 опыта, 300 монет"}}]
execute if score @s q15 matches 0 unless score @s lvl matches 14.. if score @s q14 matches 2 run tellraw @s ["",{"text":"  ✖ Каменный Дозорный: нужен уровень 14","color":"dark_gray","italic":false}]
execute if score @s q15 matches 1 run tellraw @s ["",{"text":"  … Каменный Дозорный: ещё не готово. ","color":"gray","italic":false},{"text":"арена 155, -30","color":"dark_gray","italic":false}]
execute if score @s q110 matches 0 if score @s lvl matches 13.. run tellraw @s ["",{"text":"  ❗ Звёздное серебро ","color":"yellow","italic":false},{"text":"[Принять]","color":"green","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 133"},"hoverEvent":{"action":"show_text","contents":"Найди 6 кусков звёздного серебра в дальних жилах.\nНаграда: 900 опыта, 350 монет"}}]
execute if score @s q110 matches 0 unless score @s lvl matches 13.. run tellraw @s ["",{"text":"  ✖ Звёздное серебро: нужен уровень 13","color":"dark_gray","italic":false}]
execute if score @s q110 matches 1 run tellraw @s ["",{"text":"  … Звёздное серебро: ещё не готово. ","color":"gray","italic":false},{"text":"около 160, -45","color":"dark_gray","italic":false}]
execute if score @s q111 matches 0 if score @s lvl matches 13.. run tellraw @s ["",{"text":"  ❗ Сердца камня ","color":"yellow","italic":false},{"text":"[Принять]","color":"green","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 134"},"hoverEvent":{"action":"show_text","contents":"8 каменных ядер из осколышей.\nНаграда: 800 опыта, 260 монет"}}]
execute if score @s q111 matches 0 unless score @s lvl matches 13.. run tellraw @s ["",{"text":"  ✖ Сердца камня: нужен уровень 13","color":"dark_gray","italic":false}]
execute if score @s q111 matches 1 run tellraw @s ["",{"text":"  … Сердца камня: ещё не готово. ","color":"gray","italic":false},{"text":"Каменный осколыш: 140, 5","color":"dark_gray","italic":false}]
execute if score @s q203 matches 0 if score @s lvl matches 12.. run tellraw @s ["",{"text":"  ❗ Охота: Обезумевший рудокоп ","color":"yellow","italic":false},{"text":"[Принять]","color":"green","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 142"},"hoverEvent":{"action":"show_text","contents":"Повторяемое задание: убей 15.\nНаграда: 1100 опыта, 320 монет"}}]
execute if score @s q203 matches 0 unless score @s lvl matches 12.. run tellraw @s ["",{"text":"  ✖ Охота: Обезумевший рудокоп: нужен уровень 12","color":"dark_gray","italic":false}]
execute if score @s q203 matches 1 run tellraw @s ["",{"text":"  … Охота: Обезумевший рудокоп: ещё не готово. ","color":"gray","italic":false},{"text":"около 110, 0","color":"dark_gray","italic":false}]
