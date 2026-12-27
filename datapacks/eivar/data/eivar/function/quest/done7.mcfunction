scoreboard players set @s q7 2
scoreboard players add @s xp 300
scoreboard players add @s money 90
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Паутина в чаще","color":"yellow","italic":false},{"text":"  (+300 опыта, +90 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q7 matches 1 run tag @s add qdone
execute as @a[tag=qdone] run function eivar:quest/done7
execute as @a[tag=qdone] run tag @s remove qdone
