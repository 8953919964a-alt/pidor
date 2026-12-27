clear @s *[custom_data~{mat:"champ"}] 3
scoreboard players set @s q332 0
scoreboard players add @s xp 3000
scoreboard players add @s money 1500
give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 8
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Чемпион арены","color":"yellow","italic":false},{"text":"  (+3000 опыта, +1500 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q332 matches 1 run tag @s add qdone
execute as @a[tag=qdone] run function eivar:quest/done332
execute as @a[tag=qdone] run tag @s remove qdone
