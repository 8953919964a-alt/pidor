scoreboard players set @s q17 2
scoreboard players add @s xp 1300
scoreboard players add @s money 280
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Стрелы из метели","color":"yellow","italic":false},{"text":"  (+1300 опыта, +280 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q17 matches 1 run tag @s add qdone
execute as @a[tag=qdone] run function eivar:quest/done17
execute as @a[tag=qdone] run tag @s remove qdone
