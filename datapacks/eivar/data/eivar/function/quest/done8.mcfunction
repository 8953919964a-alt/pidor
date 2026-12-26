scoreboard players set @s q8 2
scoreboard players add @s xp 500
scoreboard players add @s money 150
give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 2
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Морра","color":"yellow","italic":false},{"text":"  (+500 опыта, +150 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
