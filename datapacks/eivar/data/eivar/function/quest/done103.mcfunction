scoreboard players set @s q103 2
scoreboard players add @s xp 250
scoreboard players add @s money 60
give @s minecraft:paper[custom_name='{"text":"Медальон Лиры","color":"yellow","italic":false}',item_model="eivar:amulet",lore=['{"text":"Предмет задания","color":"gray","italic":false}'],custom_data={mat:"amulet"}] 1
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Брат Лиры","color":"yellow","italic":false},{"text":"  (+250 опыта, +60 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
