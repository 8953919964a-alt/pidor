scoreboard players set @s q20 2
scoreboard players add @s xp 2000
scoreboard players add @s money 400
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Горелая гвардия","color":"yellow","italic":false},{"text":"  (+2000 опыта, +400 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q20 matches 1 run tag @s add qdone
execute as @a[tag=qdone] run function eivar:quest/done20
execute as @a[tag=qdone] run tag @s remove qdone
