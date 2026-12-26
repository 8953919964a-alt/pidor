execute unless entity @e[tag=npc_gordey,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
tellraw @s ["",{"text":"— Изготовление —","color":"light_purple","italic":false}]
tellraw @s ["",{"text":"  ","color":"white","italic":false},{"text":"[Сделать]","color":"green","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 213"}},{"text":" Звезда заточки ","color":"white","italic":false},{"text":"из: Медная руда x6, Звёздная пыль x1","color":"gray","italic":false}]
