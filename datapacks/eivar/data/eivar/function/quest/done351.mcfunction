tag @s add qrun351
scoreboard players set @s q351 0
scoreboard players add @s xp 1500
scoreboard players add @s money 4000
give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 3
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Контракт: Аркх, Голос Бездны","color":"yellow","italic":false},{"text":"  (+1500 опыта, +4000 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q351 matches 1 unless entity @s[tag=qrun351] run function eivar:quest/done351
tag @s remove qrun351
