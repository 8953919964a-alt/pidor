scoreboard players set @s q2 2
scoreboard players add @s xp 80
scoreboard players add @s money 30
give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 1
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Первая кровь","color":"yellow","italic":false},{"text":"  (+80 опыта, +30 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q2 matches 1 run tag @s add qdone
execute as @a[tag=qdone] run function eivar:quest/done2
execute as @a[tag=qdone] run tag @s remove qdone
