advancement revoke @s only eivar:npc/fisher
scoreboard players enable @s ev
execute if score @s cls matches 0 run return run function eivar:player/choose
tellraw @s ["",{"text":"\n[Старый Юрек] ","color":"gold","italic":false,"bold":true},{"text":"Топь берёт своё, если зазеваешься.","color":"white","italic":false}]
playsound minecraft:entity.villager.ambient neutral @s
execute if score @s q10 matches 1 run function eivar:quest/done10
execute if score @s q11 matches 1 if score @s p11 matches 8.. run function eivar:quest/done11
execute if score @s q12 matches 1 if score @s p12 matches 1.. run function eivar:quest/done12
execute if score @s q11 matches 0 if score @s lvl matches 9.. if score @s q10 matches 2 run tellraw @s ["",{"text":"  ❗ Мёртвая вода ","color":"yellow","italic":false},{"text":"[Принять]","color":"green","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 111"},"hoverEvent":{"action":"show_text","contents":"Утопленники лезут на гать. Уложи 8.\nНаграда: 550 опыта, 140 монет"}}]
execute if score @s q11 matches 0 unless score @s lvl matches 9.. if score @s q10 matches 2 run tellraw @s ["",{"text":"  ✖ Мёртвая вода: нужен уровень 9","color":"dark_gray","italic":false}]
execute if score @s q11 matches 1 run tellraw @s ["",{"text":"  … Мёртвая вода: ещё не готово. ","color":"gray","italic":false},{"text":"около -110, -20","color":"dark_gray","italic":false}]
execute if score @s q12 matches 0 if score @s lvl matches 11.. if score @s q11 matches 2 run tellraw @s ["",{"text":"  ❗ Хозяин Топи ","color":"yellow","italic":false},{"text":"[Принять]","color":"green","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 112"},"hoverEvent":{"action":"show_text","contents":"Он ждёт в самой глубине. Забери осколок.\nНаграда: 800 опыта, 220 монет"}}]
execute if score @s q12 matches 0 unless score @s lvl matches 11.. if score @s q11 matches 2 run tellraw @s ["",{"text":"  ✖ Хозяин Топи: нужен уровень 11","color":"dark_gray","italic":false}]
execute if score @s q12 matches 1 run tellraw @s ["",{"text":"  … Хозяин Топи: ещё не готово. ","color":"gray","italic":false},{"text":"арена -155, -60","color":"dark_gray","italic":false}]
tellraw @s ["",{"text":"  ","color":"white","italic":false},{"text":"[Лавка]","color":"aqua","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 239"}},{"text":"  ","color":"white","italic":false}]
