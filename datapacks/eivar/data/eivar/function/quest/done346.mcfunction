scoreboard players set @s q346 0
scoreboard players add @s xp 1000
scoreboard players add @s money 3000
give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 3
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Контракт: Забытый Король Эйвар","color":"yellow","italic":false},{"text":"  (+1000 опыта, +3000 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q346 matches 1 run tag @s add qdone
execute as @a[tag=qdone] run function eivar:quest/done346
execute as @a[tag=qdone] run tag @s remove qdone
