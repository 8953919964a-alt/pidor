clear @s *[custom_data~{mat:"mithril"}] 6
scoreboard players set @s q110 2
scoreboard players add @s xp 900
scoreboard players add @s money 350
give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 4
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Звёздное серебро","color":"yellow","italic":false},{"text":"  (+900 опыта, +350 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q110 matches 1 run tag @s add qdone
execute as @a[tag=qdone] run function eivar:quest/done110
execute as @a[tag=qdone] run tag @s remove qdone
