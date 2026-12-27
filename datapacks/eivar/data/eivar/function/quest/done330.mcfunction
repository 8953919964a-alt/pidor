scoreboard players set @s q330 0
scoreboard players add @s xp 1900
scoreboard players add @s money 435
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Охота: Рыцарь бездны","color":"yellow","italic":false},{"text":"  (+1900 опыта, +435 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q330 matches 1 run tag @s add qdone
execute as @a[tag=qdone] run function eivar:quest/done330
execute as @a[tag=qdone] run tag @s remove qdone
