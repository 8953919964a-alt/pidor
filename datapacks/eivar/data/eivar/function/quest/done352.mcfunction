tag @s add qrun352
scoreboard players set @s q352 0
scoreboard players add @s xp 175
scoreboard players add @s money 440
give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 3
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Контракт: Зеркальный Рыцарь","color":"yellow","italic":false},{"text":"  (+175 опыта, +440 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q352 matches 1 unless entity @s[tag=qrun352] run function eivar:quest/done352
tag @s remove qrun352
