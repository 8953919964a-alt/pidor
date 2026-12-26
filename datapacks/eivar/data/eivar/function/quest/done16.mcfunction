scoreboard players set @s q16 2
scoreboard players add @s xp 500
scoreboard players add @s money 100
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Северная застава","color":"yellow","italic":false},{"text":"  (+500 опыта, +100 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
