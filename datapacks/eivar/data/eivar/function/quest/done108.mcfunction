tag @s add qrun108
clear @s *[custom_data~{mat:"copper"}] 10
scoreboard players set @s q108 2
scoreboard players add @s xp 400
scoreboard players add @s money 150
give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 3
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Медь для города","color":"yellow","italic":false},{"text":"  (+400 опыта, +150 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q108 matches 1 unless entity @s[tag=qrun108] run function eivar:quest/done108
tag @s remove qrun108
