execute unless entity @e[tag=npc_merchant,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s money matches 90.. run return run tellraw @s ["",{"text":"Не хватает монет.","color":"red","italic":false}]
scoreboard players remove @s money 90
give @s minecraft:paper[custom_name='{"text":"Большое зелье лечения","color":"dark_red","italic":false}',item_model="eivar:heal2",lore=['{"text":"Много здоровья и регенерация","color":"gray","italic":false}'],custom_data={use:"heal2"},max_stack_size=16,food={nutrition:0,saturation:0,can_always_eat:true},consumable={consume_seconds:0.8,animation:'drink',has_consume_particles:false}] 3
playsound minecraft:entity.villager.yes neutral @s
