scoreboard players set @s q312 0
scoreboard players add @s xp 400
scoreboard players add @s money 135
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Охота: Корсар","color":"yellow","italic":false},{"text":"  (+400 опыта, +135 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
