execute unless entity @e[tag=npc_alch,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute store result score @s tmp run clear @s *[custom_data~{mat:"moonbell"}] 0
execute if score @s tmp matches ..1 run return run tellraw @s ["",{"text":"Не хватает: Лунный колокольчик x2","color":"red","italic":false}]
execute store result score @s tmp run clear @s *[custom_data~{mat:"slime"}] 0
execute if score @s tmp matches ..0 run return run tellraw @s ["",{"text":"Не хватает: Топяная слизь x1","color":"red","italic":false}]
clear @s *[custom_data~{mat:"moonbell"}] 2
clear @s *[custom_data~{mat:"slime"}] 1
give @s minecraft:paper[custom_name='{"text":"Большое зелье лечения","color":"dark_red","italic":false}',item_model="eivar:heal2",lore=['{"text":"Много здоровья и регенерация","color":"gray","italic":false}'],custom_data={use:"heal2"},max_stack_size=16,food={nutrition:0,saturation:0,can_always_eat:true},consumable={consume_seconds:0.8,animation:'drink',has_consume_particles:false}] 2
playsound minecraft:block.anvil.use block @s
