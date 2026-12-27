tag @s add qrun316
clear @s *[custom_data~{mat:"claw"}] 6
scoreboard players set @s q316 0
scoreboard players add @s xp 660
scoreboard players add @s money 214
give @s minecraft:paper[custom_name='{"text":"Малое зелье лечения","color":"red","italic":false}',item_model="eivar:heal",lore=['{"text":"Восстанавливает здоровье","color":"gray","italic":false}'],custom_data={use:"heal"},max_stack_size=16,food={nutrition:0,saturation:0,can_always_eat:true},consumable={consume_seconds:0.8,animation:'drink',has_consume_particles:false}] 2
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Заказ: Коготь берсерка","color":"yellow","italic":false},{"text":"  (+660 опыта, +214 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q316 matches 1 unless entity @s[tag=qrun316] run function eivar:quest/done316
tag @s remove qrun316
