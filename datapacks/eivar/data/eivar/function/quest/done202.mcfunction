scoreboard players set @s q202 0
scoreboard players add @s xp 500
scoreboard players add @s money 180
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Охота: Чащобный ткач","color":"yellow","italic":false},{"text":"  (+500 опыта, +180 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
