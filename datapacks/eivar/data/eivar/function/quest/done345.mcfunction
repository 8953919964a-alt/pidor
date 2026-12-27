scoreboard players set @s q345 0
scoreboard players add @s xp 525
scoreboard players add @s money 960
give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 3
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Контракт: Пепельный Тиран","color":"yellow","italic":false},{"text":"  (+525 опыта, +960 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q345 matches 1 run tag @s add qdone
execute as @a[tag=qdone] run function eivar:quest/done345
execute as @a[tag=qdone] run tag @s remove qdone
