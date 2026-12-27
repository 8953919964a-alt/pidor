tag @s add qrun331
clear @s *[custom_data~{mat:"token"}] 1
scoreboard players set @s q331 0
scoreboard players add @s xp 900
scoreboard players add @s money 400
give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 4
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Боец арены","color":"yellow","italic":false},{"text":"  (+900 опыта, +400 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q331 matches 1 unless entity @s[tag=qrun331] run function eivar:quest/done331
tag @s remove qrun331
