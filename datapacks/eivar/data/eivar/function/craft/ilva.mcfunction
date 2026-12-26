execute unless entity @e[tag=npc_ilva,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
tellraw @s ["",{"text":"— Изготовление —","color":"light_purple","italic":false}]
tellraw @s ["",{"text":"  ","color":"white","italic":false},{"text":"[Сделать]","color":"green","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 200"}},{"text":" Малое зелье x2 ","color":"white","italic":false},{"text":"из: Солнцецвет x2","color":"gray","italic":false}]
