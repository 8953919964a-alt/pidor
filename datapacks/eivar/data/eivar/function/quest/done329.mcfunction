scoreboard players set @s q329 0
scoreboard players add @s xp 3420
scoreboard players add @s money 460
give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 4
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Аркх, Голос Бездны","color":"yellow","italic":false},{"text":"  (+3420 опыта, +460 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q329 matches 1 run tag @s add qdone
execute as @a[tag=qdone] run function eivar:quest/done329
execute as @a[tag=qdone] run tag @s remove qdone
