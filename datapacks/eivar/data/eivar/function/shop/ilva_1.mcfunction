execute unless entity @e[tag=npc_ilva,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s money matches 30.. run return run tellraw @s ["",{"text":"Не хватает монет.","color":"red","italic":false}]
scoreboard players remove @s money 30
give @s minecraft:paper[custom_name='{"text":"Зелье маны","color":"blue","italic":false}',item_model="eivar:mana",lore=['{"text":"Восстанавливает 60 маны","color":"gray","italic":false}'],custom_data={use:"mana"},max_stack_size=16,food={nutrition:0,saturation:0,can_always_eat:true},consumable={consume_seconds:0.8,animation:'drink',has_consume_particles:false}] 3
playsound minecraft:entity.villager.yes neutral @s
