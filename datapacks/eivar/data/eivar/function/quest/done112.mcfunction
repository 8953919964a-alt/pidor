tag @s add qrun112
clear @s *[custom_data~{mat:"fang"}] 8
scoreboard players set @s q112 2
scoreboard players add @s xp 1200
scoreboard players add @s money 380
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Клыки для амулетов","color":"yellow","italic":false},{"text":"  (+1200 опыта, +380 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q112 matches 1 unless entity @s[tag=qrun112] run function eivar:quest/done112
tag @s remove qrun112
