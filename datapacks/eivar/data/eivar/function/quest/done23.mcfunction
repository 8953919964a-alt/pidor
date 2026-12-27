scoreboard players set @s q23 2
scoreboard players add @s xp 5000
scoreboard players add @s money 2000
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Забытый Король","color":"yellow","italic":false},{"text":"  (+5000 опыта, +2000 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q23 matches 1 run tag @s add qdone
execute as @a[tag=qdone] run function eivar:quest/done23
execute as @a[tag=qdone] run tag @s remove qdone
