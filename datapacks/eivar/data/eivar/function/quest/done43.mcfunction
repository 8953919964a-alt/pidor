tag @s add qrun43
scoreboard players set @s q43 2
scoreboard players add @s xp 3000
scoreboard players add @s money 760
give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 4
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Чумные колбы","color":"yellow","italic":false},{"text":"  (+3000 опыта, +760 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q43 matches 1 unless entity @s[tag=qrun43] run function eivar:quest/done43
tag @s remove qrun43
