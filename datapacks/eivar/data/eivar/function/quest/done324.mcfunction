tag @s add qrun324
scoreboard players set @s q324 0
scoreboard players add @s xp 680
scoreboard players add @s money 225
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Охота: Костяной стрелок","color":"yellow","italic":false},{"text":"  (+680 опыта, +225 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q324 matches 1 unless entity @s[tag=qrun324] run function eivar:quest/done324
tag @s remove qrun324
