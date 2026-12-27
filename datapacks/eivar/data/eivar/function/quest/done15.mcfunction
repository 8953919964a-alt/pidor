scoreboard players set @s q15 2
scoreboard players add @s xp 1200
scoreboard players add @s money 300
give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 3
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Каменный Дозорный","color":"yellow","italic":false},{"text":"  (+1200 опыта, +300 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q15 matches 1 run tag @s add qdone
execute as @a[tag=qdone] run function eivar:quest/done15
execute as @a[tag=qdone] run tag @s remove qdone
