tag @s add qrun341
scoreboard players set @s q341 0
scoreboard players add @s xp 112
scoreboard players add @s money 260
give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 3
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Контракт: Прядильщица Морра","color":"yellow","italic":false},{"text":"  (+112 опыта, +260 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q341 matches 1 unless entity @s[tag=qrun341] run function eivar:quest/done341
tag @s remove qrun341
