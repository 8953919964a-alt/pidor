advancement revoke @s only eivar:fish
execute store result score #f tmp run random value 1..100
scoreboard players operation #c tmp = @s lvl
scoreboard players add #c tmp 4
scoreboard players operation @s money += #c tmp
execute if score #f tmp matches ..6 run give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 1
execute if score #f tmp matches ..6 run tellraw @s ["",{"text":"✦ В сетях звезда заточки!","color":"gold","italic":false}]
execute if score #f tmp matches 7..16 run give @s minecraft:paper[custom_name='{"text":"Большое зелье лечения","color":"dark_red","italic":false}',item_model="eivar:heal2",lore=['{"text":"Много здоровья и регенерация","color":"gray","italic":false}'],custom_data={use:"heal2"},max_stack_size=16,food={nutrition:0,saturation:0,can_always_eat:true},consumable={consume_seconds:0.8,animation:'drink',has_consume_particles:false}] 1
execute if score #f tmp matches 17..18 run scoreboard players add @s money 250
execute if score #f tmp matches 17..18 run tellraw @s ["",{"text":"✦ Кошель утопленника: +250 монет","color":"gold","italic":false}]
title @s actionbar {"text":"Улов: монеты","color":"aqua","italic":false}
