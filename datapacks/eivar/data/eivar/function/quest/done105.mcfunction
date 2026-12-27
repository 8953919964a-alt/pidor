clear @s *[custom_data~{mat:"venom"}] 5
scoreboard players set @s q105 2
scoreboard players add @s xp 350
scoreboard players add @s money 110
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Ядовитая охота","color":"yellow","italic":false},{"text":"  (+350 опыта, +110 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q105 matches 1 run tag @s add qdone
execute as @a[tag=qdone] run function eivar:quest/done105
execute as @a[tag=qdone] run tag @s remove qdone
