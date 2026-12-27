tag @s add qrun343
scoreboard players set @s q343 0
scoreboard players add @s xp 275
scoreboard players add @s money 560
give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 3
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Контракт: Каменный Дозорный","color":"yellow","italic":false},{"text":"  (+275 опыта, +560 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q343 matches 1 unless entity @s[tag=qrun343] run function eivar:quest/done343
tag @s remove qrun343
