clear @s *[custom_data~{mat:"page"}] 7
scoreboard players set @s q115 2
scoreboard players add @s xp 2000
scoreboard players add @s money 1000
give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 6
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Утраченная летопись","color":"yellow","italic":false},{"text":"  (+2000 опыта, +1000 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q115 matches 1 run tag @s add qdone
execute as @a[tag=qdone] run function eivar:quest/done115
execute as @a[tag=qdone] run tag @s remove qdone
