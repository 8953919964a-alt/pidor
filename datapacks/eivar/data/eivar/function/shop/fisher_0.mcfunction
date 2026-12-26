execute unless entity @e[tag=npc_fisher,distance=..8] run return run tellraw @s ["",{"text":"Подойди ближе к тому, с кем говоришь.","color":"red","italic":false}]
execute unless score @s money matches 50.. run return run tellraw @s ["",{"text":"Не хватает монет.","color":"red","italic":false}]
scoreboard players remove @s money 50
give @s minecraft:fishing_rod[custom_name='{"text":"Удочка Юрека","color":"aqua","italic":false}',item_model="minecraft:fishing_rod",lore=['{"text":"ПКМ у воды: рыбалка","color":"gray","italic":false}'],custom_data={kit:1b},unbreakable={show_in_tooltip:false}] 1
playsound minecraft:entity.villager.yes neutral @s
