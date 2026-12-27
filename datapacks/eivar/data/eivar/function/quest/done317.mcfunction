tag @s add qrun317
scoreboard players set @s q317 0
scoreboard players add @s xp 792
scoreboard players add @s money 244
give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 4
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Лунная Волчица Рэна","color":"yellow","italic":false},{"text":"  (+792 опыта, +244 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q317 matches 1 unless entity @s[tag=qrun317] run function eivar:quest/done317
tag @s remove qrun317
