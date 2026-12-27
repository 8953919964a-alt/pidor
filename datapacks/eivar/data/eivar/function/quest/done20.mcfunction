tag @s add qrun20
scoreboard players set @s q20 2
scoreboard players add @s xp 2000
scoreboard players add @s money 400
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Горелая гвардия","color":"yellow","italic":false},{"text":"  (+2000 опыта, +400 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q20 matches 1 unless entity @s[tag=qrun20] run function eivar:quest/done20
tag @s remove qrun20
