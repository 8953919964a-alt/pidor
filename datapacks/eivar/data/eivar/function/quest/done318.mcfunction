scoreboard players set @s q318 0
scoreboard players add @s xp 440
scoreboard players add @s money 165
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Охота: Лунный берсерк","color":"yellow","italic":false},{"text":"  (+440 опыта, +165 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q318 matches 1 run tag @s add qdone
execute as @a[tag=qdone] run function eivar:quest/done318
execute as @a[tag=qdone] run tag @s remove qdone
