scoreboard players set @s q3 2
scoreboard players add @s xp 150
scoreboard players add @s money 60
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Знамя на востоке","color":"yellow","italic":false},{"text":"  (+150 опыта, +60 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
