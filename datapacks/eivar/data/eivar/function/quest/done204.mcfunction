tag @s add qrun204
scoreboard players set @s q204 0
scoreboard players add @s xp 2400
scoreboard players add @s money 600
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Охота: Горелый латник","color":"yellow","italic":false},{"text":"  (+2400 опыта, +600 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q204 matches 1 unless entity @s[tag=qrun204] run function eivar:quest/done204
tag @s remove qrun204
