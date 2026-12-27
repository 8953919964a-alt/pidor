scoreboard players set @s q19 2
scoreboard players add @s xp 700
scoreboard players add @s money 120
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Последний костёр","color":"yellow","italic":false},{"text":"  (+700 опыта, +120 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q19 matches 1 run tag @s add qdone
execute as @a[tag=qdone] run function eivar:quest/done19
execute as @a[tag=qdone] run tag @s remove qdone
