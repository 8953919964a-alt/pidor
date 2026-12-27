scoreboard players set @s q6 2
scoreboard players add @s xp 150
scoreboard players add @s money 50
give @s minecraft:paper[custom_name='{"text":"Свиток: Альденгард","color":"yellow","italic":false}',item_model="eivar:tp_city",lore=['{"text":"Телепорт в город","color":"gray","italic":false}'],custom_data={use:"tp_city"},max_stack_size=16,food={nutrition:0,saturation:0,can_always_eat:true},consumable={consume_seconds:2,animation:'drink',has_consume_particles:false}] 2
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Дорога в Альденгард","color":"yellow","italic":false},{"text":"  (+150 опыта, +50 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q6 matches 1 run tag @s add qdone
execute as @a[tag=qdone] run function eivar:quest/done6
execute as @a[tag=qdone] run tag @s remove qdone
