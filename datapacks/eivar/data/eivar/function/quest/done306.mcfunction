scoreboard players set @s q306 0
scoreboard players add @s xp 220
scoreboard players add @s money 90
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Охота: Ожившее пугало","color":"yellow","italic":false},{"text":"  (+220 опыта, +90 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
