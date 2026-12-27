scoreboard players set @s q10 2
scoreboard players add @s xp 250
scoreboard players add @s money 60
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Шёпот топей","color":"yellow","italic":false},{"text":"  (+250 опыта, +60 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q10 matches 1 run tag @s add qdone
execute as @a[tag=qdone] run function eivar:quest/done10
execute as @a[tag=qdone] run tag @s remove qdone
