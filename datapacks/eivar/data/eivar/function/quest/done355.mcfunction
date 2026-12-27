scoreboard players set @s q355 0
scoreboard players add @s xp 550
scoreboard players add @s money 1000
give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 3
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Контракт: Громовой Жрец","color":"yellow","italic":false},{"text":"  (+550 опыта, +1000 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q355 matches 1 run tag @s add qdone
execute as @a[tag=qdone] run function eivar:quest/done355
execute as @a[tag=qdone] run tag @s remove qdone
