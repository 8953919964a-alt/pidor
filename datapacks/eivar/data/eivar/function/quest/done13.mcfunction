scoreboard players set @s q13 2
scoreboard players add @s xp 350
scoreboard players add @s money 80
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Медный кряж","color":"yellow","italic":false},{"text":"  (+350 опыта, +80 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q13 matches 1 run tag @s add qdone
execute as @a[tag=qdone] run function eivar:quest/done13
execute as @a[tag=qdone] run tag @s remove qdone
