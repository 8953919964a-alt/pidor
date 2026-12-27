tag @s add qrun344
scoreboard players set @s q344 0
scoreboard players add @s xp 375
scoreboard players add @s money 720
give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 3
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Контракт: Стужная Сельга","color":"yellow","italic":false},{"text":"  (+375 опыта, +720 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q344 matches 1 unless entity @s[tag=qrun344] run function eivar:quest/done344
tag @s remove qrun344
