scoreboard players set @s q203 0
scoreboard players add @s xp 1100
scoreboard players add @s money 320
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Охота: Обезумевший рудокоп","color":"yellow","italic":false},{"text":"  (+1100 опыта, +320 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q203 matches 1 run tag @s add qdone
execute as @a[tag=qdone] run function eivar:quest/done203
execute as @a[tag=qdone] run tag @s remove qdone
