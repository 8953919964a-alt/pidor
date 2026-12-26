execute unless entity @e[tag=npc_smith2,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute store result score @s tmp run clear @s *[custom_data~{mat:"mithril"}] 0
execute if score @s tmp matches ..2 run return run tellraw @s ["",{"text":"Не хватает: Звёздное серебро x3","color":"red","italic":false}]
execute store result score @s tmp run clear @s *[custom_data~{mat:"dust"}] 0
execute if score @s tmp matches ..1 run return run tellraw @s ["",{"text":"Не хватает: Звёздная пыль x2","color":"red","italic":false}]
clear @s *[custom_data~{mat:"mithril"}] 3
clear @s *[custom_data~{mat:"dust"}] 2
give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 2
playsound minecraft:block.anvil.use block @s
