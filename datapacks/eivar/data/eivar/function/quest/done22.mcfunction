tag @s add qrun22
scoreboard players set @s q22 2
scoreboard players add @s xp 800
scoreboard players add @s money 200
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Врата склепа","color":"yellow","italic":false},{"text":"  (+800 опыта, +200 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q22 matches 1 unless entity @s[tag=qrun22] run function eivar:quest/done22
tag @s remove qrun22
