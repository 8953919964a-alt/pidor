scoreboard players set @s q19 2
scoreboard players add @s xp 700
scoreboard players add @s money 120
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Последний костёр","color":"yellow","italic":false},{"text":"  (+700 опыта, +120 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
