scoreboard players set @s q327 0
scoreboard players add @s xp 2280
scoreboard players add @s money 400
give @s minecraft:paper[custom_name='{"text":"Малое зелье лечения","color":"red","italic":false}',item_model="eivar:heal",lore=['{"text":"Восстанавливает здоровье","color":"gray","italic":false}'],custom_data={use:"heal"},max_stack_size=16,food={nutrition:0,saturation:0,can_always_eat:true},consumable={consume_seconds:0.8,animation:'drink',has_consume_particles:false}] 2
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Угроза: Рыцарь бездны","color":"yellow","italic":false},{"text":"  (+2280 опыта, +400 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q327 matches 1 run tag @s add qdone
execute as @a[tag=qdone] run function eivar:quest/done327
execute as @a[tag=qdone] run tag @s remove qdone
