tag @s add qrun305
scoreboard players set @s q305 0
scoreboard players add @s xp 396
scoreboard players add @s money 184
give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 4
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Соломенный Король","color":"yellow","italic":false},{"text":"  (+396 опыта, +184 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q305 matches 1 unless entity @s[tag=qrun305] run function eivar:quest/done305
tag @s remove qrun305
