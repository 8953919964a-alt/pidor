scoreboard players set @s q340 0
scoreboard players add @s xp 55
scoreboard players add @s money 160
give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 3
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Контракт: Атаман Грач","color":"yellow","italic":false},{"text":"  (+55 опыта, +160 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
