clear @s *[custom_data~{mat:"ashroot"}] 6
scoreboard players set @s q114 2
scoreboard players add @s xp 1300
scoreboard players add @s money 420
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Пепельный корень","color":"yellow","italic":false},{"text":"  (+1300 опыта, +420 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q114 matches 1 run tag @s add qdone
execute as @a[tag=qdone] run function eivar:quest/done114
execute as @a[tag=qdone] run tag @s remove qdone
