clear @s *[custom_data~{mat:"hide"}] 6
scoreboard players set @s q101 2
scoreboard players add @s xp 90
scoreboard players add @s money 40
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Шкуры на зиму","color":"yellow","italic":false},{"text":"  (+90 опыта, +40 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q101 matches 1 run tag @s add qdone
execute as @a[tag=qdone] run function eivar:quest/done101
execute as @a[tag=qdone] run tag @s remove qdone
