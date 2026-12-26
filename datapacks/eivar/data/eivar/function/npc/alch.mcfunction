advancement revoke @s only eivar:npc/alch
scoreboard players enable @s ev
execute if score @s cls matches 0 run return run function eivar:player/choose
tellraw @s ["",{"text":"\n[Алхимик Фелис] ","color":"gold","italic":false,"bold":true},{"text":"Три корешка, капля удачи, и не взрывается. Обычно.","color":"white","italic":false}]
playsound minecraft:entity.villager.ambient neutral @s
execute if score @s q109 matches 1 if score @s p109 matches 5.. run function eivar:quest/done109
execute if score @s q109 matches 0 if score @s lvl matches 9.. run tellraw @s ["",{"text":"  ❗ Жабьи камни ","color":"yellow","italic":false},{"text":"[Принять]","color":"green","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 132"},"hoverEvent":{"action":"show_text","contents":"Принеси 5 жабьих камней.\nНаграда: 500 опыта, 160 монет"}}]
execute if score @s q109 matches 0 unless score @s lvl matches 9.. run tellraw @s ["",{"text":"  ✖ Жабьи камни: нужен уровень 9","color":"dark_gray","italic":false}]
execute if score @s q109 matches 1 run tellraw @s ["",{"text":"  … Жабьи камни: ещё не готово. ","color":"gray","italic":false},{"text":"Болотная знахарка: -145, -20","color":"dark_gray","italic":false}]
tellraw @s ["",{"text":"  ","color":"white","italic":false},{"text":"[Изготовить]","color":"light_purple","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 232"}},{"text":"  ","color":"white","italic":false}]
