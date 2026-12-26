scoreboard players set @s q41 2
scoreboard players add @s xp 1400
scoreboard players add @s money 440
give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 4
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Отражение в стекле","color":"yellow","italic":false},{"text":"  (+1400 опыта, +440 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
