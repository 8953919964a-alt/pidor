clear @s *[custom_data~{mat:"moonbell"}] 6
scoreboard players set @s q106 2
scoreboard players add @s xp 350
scoreboard players add @s money 100
give @s minecraft:paper[custom_name='{"text":"Большое зелье лечения","color":"dark_red","italic":false}',item_model="eivar:heal2",lore=['{"text":"Много здоровья и регенерация","color":"gray","italic":false}'],custom_data={use:"heal2"},max_stack_size=16,food={nutrition:0,saturation:0,can_always_eat:true},consumable={consume_seconds:0.8,animation:'drink',has_consume_particles:false}] 3
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Лунные колокольчики","color":"yellow","italic":false},{"text":"  (+350 опыта, +100 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q106 matches 1 run tag @s add qdone
execute as @a[tag=qdone] run function eivar:quest/done106
execute as @a[tag=qdone] run tag @s remove qdone
