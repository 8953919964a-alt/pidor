tag @s add qrun113
scoreboard players set @s q113 2
scoreboard players add @s xp 600
scoreboard players add @s money 200
give @s minecraft:paper[custom_name='{"text":"Большое зелье лечения","color":"dark_red","italic":false}',item_model="eivar:heal2",lore=['{"text":"Много здоровья и регенерация","color":"gray","italic":false}'],custom_data={use:"heal2"},max_stack_size=16,food={nutrition:0,saturation:0,can_always_eat:true},consumable={consume_seconds:0.8,animation:'drink',has_consume_particles:false}] 5
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Тайны севера","color":"yellow","italic":false},{"text":"  (+600 опыта, +200 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q113 matches 1 unless entity @s[tag=qrun113] run function eivar:quest/done113
tag @s remove qrun113
