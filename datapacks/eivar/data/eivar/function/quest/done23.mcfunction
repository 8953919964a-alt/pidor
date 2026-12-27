tag @s add qrun23
scoreboard players set @s q23 2
scoreboard players add @s xp 5000
scoreboard players add @s money 2000
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Забытый Король","color":"yellow","italic":false},{"text":"  (+5000 опыта, +2000 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q23 matches 1 unless entity @s[tag=qrun23] run function eivar:quest/done23
tag @s remove qrun23
