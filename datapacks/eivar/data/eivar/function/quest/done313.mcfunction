tag @s add qrun313
scoreboard players set @s q313 0
scoreboard players add @s xp 264
scoreboard players add @s money 124
give @s minecraft:paper[custom_name='{"text":"Малое зелье лечения","color":"red","italic":false}',item_model="eivar:heal",lore=['{"text":"Восстанавливает здоровье","color":"gray","italic":false}'],custom_data={use:"heal"},max_stack_size=16,food={nutrition:0,saturation:0,can_always_eat:true},consumable={consume_seconds:0.8,animation:'drink',has_consume_particles:false}] 2
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Зачистка: Лунный охотник","color":"yellow","italic":false},{"text":"  (+264 опыта, +124 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q313 matches 1 unless entity @s[tag=qrun313] run function eivar:quest/done313
tag @s remove qrun313
