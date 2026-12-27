scoreboard players set @s q202 0
scoreboard players add @s xp 500
scoreboard players add @s money 180
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Охота: Чащобный ткач","color":"yellow","italic":false},{"text":"  (+500 опыта, +180 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q202 matches 1 run tag @s add qdone
execute as @a[tag=qdone] run function eivar:quest/done202
execute as @a[tag=qdone] run tag @s remove qdone
