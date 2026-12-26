execute unless entity @e[tag=npc_merchant,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s money matches 10.. run return run tellraw @s ["",{"text":"Не хватает монет.","color":"red","italic":false}]
scoreboard players remove @s money 10
give @s minecraft:bread[custom_name='{"text":"Походный хлеб","color":"white","italic":false}',item_model="eivar:bread",custom_data={}] 8
playsound minecraft:entity.villager.yes neutral @s
