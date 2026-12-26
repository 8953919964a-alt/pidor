clear @s *[custom_data~{mat:"pearl"}] 6
scoreboard players set @s q308 0
scoreboard players add @s xp 360
scoreboard players add @s money 130
give @s minecraft:paper[custom_name='{"text":"Малое зелье лечения","color":"red","italic":false}',item_model="eivar:heal",lore=['{"text":"Восстанавливает здоровье","color":"gray","italic":false}'],custom_data={use:"heal"},max_stack_size=16,food={nutrition:0,saturation:0,can_always_eat:true},consumable={consume_seconds:0.8,animation:'drink',has_consume_particles:false}] 2
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Трофеи: Чёрная жемчужина","color":"yellow","italic":false},{"text":"  (+360 опыта, +130 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
