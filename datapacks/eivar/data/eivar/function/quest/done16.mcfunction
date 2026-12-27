scoreboard players set @s q16 2
scoreboard players add @s xp 500
scoreboard players add @s money 100
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Северная застава","color":"yellow","italic":false},{"text":"  (+500 опыта, +100 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q16 matches 1 run tag @s add qdone
execute as @a[tag=qdone] run function eivar:quest/done16
execute as @a[tag=qdone] run tag @s remove qdone
