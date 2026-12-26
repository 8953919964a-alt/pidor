scoreboard players set @s q10 2
scoreboard players add @s xp 250
scoreboard players add @s money 60
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Шёпот топей","color":"yellow","italic":false},{"text":"  (+250 опыта, +60 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
