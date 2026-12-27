scoreboard players set @s q11 2
scoreboard players add @s xp 550
scoreboard players add @s money 140
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Мёртвая вода","color":"yellow","italic":false},{"text":"  (+550 опыта, +140 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q11 matches 1 run tag @s add qdone
execute as @a[tag=qdone] run function eivar:quest/done11
execute as @a[tag=qdone] run tag @s remove qdone
