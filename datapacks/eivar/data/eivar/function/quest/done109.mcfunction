clear @s *[custom_data~{mat:"toad"}] 5
scoreboard players set @s q109 2
scoreboard players add @s xp 500
scoreboard players add @s money 160
give @s minecraft:paper[custom_name='{"text":"Зелье маны","color":"blue","italic":false}',item_model="eivar:mana",lore=['{"text":"Восстанавливает 60 маны","color":"gray","italic":false}'],custom_data={use:"mana"},max_stack_size=16,food={nutrition:0,saturation:0,can_always_eat:true},consumable={consume_seconds:0.8,animation:'drink',has_consume_particles:false}] 5
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Жабьи камни","color":"yellow","italic":false},{"text":"  (+500 опыта, +160 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q109 matches 1 run tag @s add qdone
execute as @a[tag=qdone] run function eivar:quest/done109
execute as @a[tag=qdone] run tag @s remove qdone
