advancement revoke @s only eivar:npc/exile
scoreboard players enable @s ev
execute if score @s cls matches 0 run return run function eivar:player/choose
tellraw @s ["",{"text":"\n[Изгнанник Каин] ","color":"gold","italic":false,"bold":true},{"text":"Я служил Королю. Лучше бы не служил.","color":"white","italic":false}]
playsound minecraft:entity.villager.ambient neutral @s
execute if score @s q19 matches 1 run function eivar:quest/done19
execute if score @s q20 matches 1 if score @s p20 matches 10.. run function eivar:quest/done20
execute if score @s q21 matches 1 if score @s p21 matches 1.. run function eivar:quest/done21
execute if score @s q114 matches 1 if score @s p114 matches 6.. run function eivar:quest/done114
execute if score @s q204 matches 1 if score @s p204 matches 15.. run function eivar:quest/done204
execute if score @s q20 matches 0 if score @s lvl matches 20.. if score @s q19 matches 2 run tellraw @s ["",{"text":"  ❗ Горелая гвардия ","color":"yellow","italic":false},{"text":"[Принять]","color":"green","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 120"},"hoverEvent":{"action":"show_text","contents":"Перебей 10 горелых латников.\nНаграда: 2000 опыта, 400 монет"}}]
execute if score @s q20 matches 0 unless score @s lvl matches 20.. if score @s q19 matches 2 run tellraw @s ["",{"text":"  ✖ Горелая гвардия: нужен уровень 20","color":"dark_gray","italic":false}]
execute if score @s q20 matches 1 run tellraw @s ["",{"text":"  … Горелая гвардия: ещё не готово. ","color":"gray","italic":false},{"text":"около 105, -140","color":"dark_gray","italic":false}]
execute if score @s q21 matches 0 if score @s lvl matches 22.. if score @s q20 matches 2 run tellraw @s ["",{"text":"  ❗ Пепельный Тиран ","color":"yellow","italic":false},{"text":"[Принять]","color":"green","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 121"},"hoverEvent":{"action":"show_text","contents":"Мой бывший командир. Даруй ему покой.\nНаграда: 2600 опыта, 500 монет"}}]
execute if score @s q21 matches 0 unless score @s lvl matches 22.. if score @s q20 matches 2 run tellraw @s ["",{"text":"  ✖ Пепельный Тиран: нужен уровень 22","color":"dark_gray","italic":false}]
execute if score @s q21 matches 1 run tellraw @s ["",{"text":"  … Пепельный Тиран: ещё не готово. ","color":"gray","italic":false},{"text":"арена 135, -155","color":"dark_gray","italic":false}]
execute if score @s q114 matches 0 if score @s lvl matches 19.. run tellraw @s ["",{"text":"  ❗ Пепельный корень ","color":"yellow","italic":false},{"text":"[Принять]","color":"green","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 137"},"hoverEvent":{"action":"show_text","contents":"6 пепельных корней из пустошей.\nНаграда: 1300 опыта, 420 монет"}}]
execute if score @s q114 matches 0 unless score @s lvl matches 19.. run tellraw @s ["",{"text":"  ✖ Пепельный корень: нужен уровень 19","color":"dark_gray","italic":false}]
execute if score @s q114 matches 1 run tellraw @s ["",{"text":"  … Пепельный корень: ещё не готово. ","color":"gray","italic":false},{"text":"около 75, -110","color":"dark_gray","italic":false}]
execute if score @s q204 matches 0 if score @s lvl matches 20.. run tellraw @s ["",{"text":"  ❗ Охота: Горелый латник ","color":"yellow","italic":false},{"text":"[Принять]","color":"green","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 143"},"hoverEvent":{"action":"show_text","contents":"Повторяемое задание: убей 15.\nНаграда: 2400 опыта, 600 монет"}}]
execute if score @s q204 matches 0 unless score @s lvl matches 20.. run tellraw @s ["",{"text":"  ✖ Охота: Горелый латник: нужен уровень 20","color":"dark_gray","italic":false}]
execute if score @s q204 matches 1 run tellraw @s ["",{"text":"  … Охота: Горелый латник: ещё не готово. ","color":"gray","italic":false},{"text":"около 105, -140","color":"dark_gray","italic":false}]
tellraw @s ["",{"text":"  ","color":"white","italic":false},{"text":"[Лавка]","color":"aqua","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 249"}},{"text":"  ","color":"white","italic":false}]
