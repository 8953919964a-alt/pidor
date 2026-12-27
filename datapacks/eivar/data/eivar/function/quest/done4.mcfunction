clear @s *[custom_data~{mat:"badge"}] 5
scoreboard players set @s q4 2
scoreboard players add @s xp 160
scoreboard players add @s money 60
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Чужие нашивки","color":"yellow","italic":false},{"text":"  (+160 опыта, +60 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q4 matches 1 run tag @s add qdone
execute as @a[tag=qdone] run function eivar:quest/done4
execute as @a[tag=qdone] run tag @s remove qdone
