tag @s add qrun312
scoreboard players set @s q312 0
scoreboard players add @s xp 400
scoreboard players add @s money 135
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Охота: Корсар","color":"yellow","italic":false},{"text":"  (+400 опыта, +135 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q312 matches 1 unless entity @s[tag=qrun312] run function eivar:quest/done312
tag @s remove qrun312
