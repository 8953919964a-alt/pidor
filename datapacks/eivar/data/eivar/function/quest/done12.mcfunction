tag @s add qrun12
scoreboard players set @s q12 2
scoreboard players add @s xp 800
scoreboard players add @s money 220
give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 3
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Хозяин Топи","color":"yellow","italic":false},{"text":"  (+800 опыта, +220 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q12 matches 1 unless entity @s[tag=qrun12] run function eivar:quest/done12
tag @s remove qrun12
