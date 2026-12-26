execute unless entity @e[tag=npc_gordey,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute store result score @s tmp run clear @s *[custom_data~{mat:"copper"}] 0
execute if score @s tmp matches ..5 run return run tellraw @s ["",{"text":"Не хватает: Медная руда x6","color":"red","italic":false}]
execute store result score @s tmp run clear @s *[custom_data~{mat:"dust"}] 0
execute if score @s tmp matches ..0 run return run tellraw @s ["",{"text":"Не хватает: Звёздная пыль x1","color":"red","italic":false}]
clear @s *[custom_data~{mat:"copper"}] 6
clear @s *[custom_data~{mat:"dust"}] 1
give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 1
playsound minecraft:block.anvil.use block @s
