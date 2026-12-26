scoreboard players set @s q350 0
scoreboard players add @s xp 350
scoreboard players add @s money 680
give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 3
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Контракт: Костяной Пастырь","color":"yellow","italic":false},{"text":"  (+350 опыта, +680 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
