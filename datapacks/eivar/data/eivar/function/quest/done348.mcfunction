tag @s add qrun348
scoreboard players set @s q348 0
scoreboard players add @s xp 175
scoreboard players add @s money 440
give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 3
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Контракт: Капитан Солёный Клык","color":"yellow","italic":false},{"text":"  (+175 опыта, +440 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q348 matches 1 unless entity @s[tag=qrun348] run function eivar:quest/done348
tag @s remove qrun348
