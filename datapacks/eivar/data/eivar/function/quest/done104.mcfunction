clear @s *[custom_data~{mat:"amulet"}] 1
scoreboard players set @s q104 2
scoreboard players add @s xp 200
scoreboard players add @s money 100
give @s minecraft:paper[custom_name='{"text":"Зелье маны","color":"blue","italic":false}',item_model="eivar:mana",lore=['{"text":"Восстанавливает 60 маны","color":"gray","italic":false}'],custom_data={use:"mana"},max_stack_size=16,food={nutrition:0,saturation:0,can_always_eat:true},consumable={consume_seconds:0.8,animation:'drink',has_consume_particles:false}] 3
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Медальон","color":"yellow","italic":false},{"text":"  (+200 опыта, +100 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q104 matches 1 run tag @s add qdone
execute as @a[tag=qdone] run function eivar:quest/done104
execute as @a[tag=qdone] run tag @s remove qdone
