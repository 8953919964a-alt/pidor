execute unless entity @e[tag=npc_alch,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute store result score @s tmp run clear @s *[custom_data~{mat:"ashroot"}] 0
execute if score @s tmp matches ..1 run return run tellraw @s ["",{"text":"Не хватает: Пепельный корень x2","color":"red","italic":false}]
execute store result score @s tmp run clear @s *[custom_data~{mat:"venom"}] 0
execute if score @s tmp matches ..1 run return run tellraw @s ["",{"text":"Не хватает: Ядовитая железа x2","color":"red","italic":false}]
clear @s *[custom_data~{mat:"ashroot"}] 2
clear @s *[custom_data~{mat:"venom"}] 2
give @s minecraft:paper[custom_name='{"text":"Эликсир ярости","color":"gold","italic":false}',item_model="eivar:elixir",lore=['{"text":"Сила II и скорость на 60 с","color":"gray","italic":false}'],custom_data={use:"elixir"},max_stack_size=16,food={nutrition:0,saturation:0,can_always_eat:true},consumable={consume_seconds:0.8,animation:'drink',has_consume_particles:false}] 1
playsound minecraft:block.anvil.use block @s
