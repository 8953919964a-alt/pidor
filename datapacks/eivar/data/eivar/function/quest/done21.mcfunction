scoreboard players set @s q21 2
scoreboard players add @s xp 2600
scoreboard players add @s money 500
give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 5
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Пепельный Тиран","color":"yellow","italic":false},{"text":"  (+2600 опыта, +500 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q21 matches 1 run tag @s add qdone
execute as @a[tag=qdone] run function eivar:quest/done21
execute as @a[tag=qdone] run tag @s remove qdone
