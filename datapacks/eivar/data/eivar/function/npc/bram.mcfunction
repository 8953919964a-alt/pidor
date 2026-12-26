advancement revoke @s only eivar:npc/bram
scoreboard players enable @s ev
execute if score @s cls matches 0 run return run function eivar:player/choose
tellraw @s ["",{"text":"\n[Староста Брам] ","color":"gold","italic":false,"bold":true},{"text":"Ты очнулся у реки без памяти... Значит, и тебя коснулся Раскол.","color":"white","italic":false}]
playsound minecraft:entity.villager.ambient neutral @s
execute if score @s q4 matches 1 if score @s p4 matches 5.. run function eivar:quest/done4
execute if score @s q5 matches 1 if score @s p5 matches 1.. run function eivar:quest/done5
execute if score @s q104 matches 1 if score @s p104 matches 1.. run function eivar:quest/done104
execute if score @s q1 matches 0 if score @s lvl matches 1.. run tellraw @s ["",{"text":"  ❗ Кто ты? ","color":"yellow","italic":false},{"text":"[Принять]","color":"green","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 101"},"hoverEvent":{"action":"show_text","contents":"Познакомься с кузнецом Гордеем у восточного края деревни. Без клинка тут не выжить.\nНаграда: 30 опыта, 15 монет"}}]
execute if score @s q5 matches 0 if score @s lvl matches 4.. if score @s q4 matches 2 run tellraw @s ["",{"text":"  ❗ Атаман Грач ","color":"yellow","italic":false},{"text":"[Принять]","color":"green","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 105"},"hoverEvent":{"action":"show_text","contents":"Нашивки Грача. У него осколок, от которого люди звереют. Убей атамана в дальнем углу лагеря.\nНаграда: 260 опыта, 100 монет"}}]
execute if score @s q5 matches 0 unless score @s lvl matches 4.. if score @s q4 matches 2 run tellraw @s ["",{"text":"  ✖ Атаман Грач: нужен уровень 4","color":"dark_gray","italic":false}]
execute if score @s q5 matches 1 run tellraw @s ["",{"text":"  … Атаман Грач: ещё не готово. ","color":"gray","italic":false},{"text":"арена 118, 130","color":"dark_gray","italic":false}]
execute if score @s q6 matches 0 if score @s lvl matches 1.. if score @s q5 matches 2 run tellraw @s ["",{"text":"  ❗ Дорога в Альденгард ","color":"yellow","italic":false},{"text":"[Принять]","color":"green","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 106"},"hoverEvent":{"action":"show_text","contents":"Отнеси моё письмо капитану Варде в город к северу.\nНаграда: 150 опыта, 50 монет"}}]
