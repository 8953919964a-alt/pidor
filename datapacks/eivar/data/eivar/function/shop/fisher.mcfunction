execute unless entity @e[tag=npc_fisher,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
tellraw @s ["",{"text":"— Лавка —","color":"aqua","italic":false}]
tellraw @s ["",{"text":"  ","color":"white","italic":false},{"text":"[Купить]","color":"green","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 240"}},{"text":" Удочка (рыбалка: монеты и редкости) ","color":"white","italic":false},{"text":"50 монет","color":"gold","italic":false}]
