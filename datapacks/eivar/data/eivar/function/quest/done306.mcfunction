tag @s add qrun306
scoreboard players set @s q306 0
scoreboard players add @s xp 220
scoreboard players add @s money 90
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Охота: Ожившее пугало","color":"yellow","italic":false},{"text":"  (+220 опыта, +90 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q306 matches 1 unless entity @s[tag=qrun306] run function eivar:quest/done306
tag @s remove qrun306
