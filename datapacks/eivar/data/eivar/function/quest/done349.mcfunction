tag @s add qrun349
scoreboard players set @s q349 0
scoreboard players add @s xp 225
scoreboard players add @s money 520
give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 3
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Контракт: Лунная Волчица Рэна","color":"yellow","italic":false},{"text":"  (+225 опыта, +520 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q349 matches 1 unless entity @s[tag=qrun349] run function eivar:quest/done349
tag @s remove qrun349
