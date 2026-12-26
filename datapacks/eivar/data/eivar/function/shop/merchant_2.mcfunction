execute unless entity @e[tag=npc_merchant,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s money matches 30.. run return run tellraw @s ["",{"text":"Не хватает монет.","color":"red","italic":false}]
scoreboard players remove @s money 30
give @s minecraft:paper[custom_name='{"text":"Свиток: Альденгард","color":"yellow","italic":false}',item_model="eivar:tp_city",lore=['{"text":"Телепорт в город","color":"gray","italic":false}'],custom_data={use:"tp_city"},max_stack_size=16,food={nutrition:0,saturation:0,can_always_eat:true},consumable={consume_seconds:2,animation:'drink',has_consume_particles:false}] 3
playsound minecraft:entity.villager.yes neutral @s
