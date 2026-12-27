tag @s add qrun201
scoreboard players set @s q201 0
scoreboard players add @s xp 120
scoreboard players add @s money 60
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Охота: Дикий кабанчик","color":"yellow","italic":false},{"text":"  (+120 опыта, +60 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q201 matches 1 unless entity @s[tag=qrun201] run function eivar:quest/done201
tag @s remove qrun201
